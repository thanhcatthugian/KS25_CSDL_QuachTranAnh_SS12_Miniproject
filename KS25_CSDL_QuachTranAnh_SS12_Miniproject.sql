drop database if exists ss12miniproject;
create database ss12miniproject;
use ss12miniproject;

create table users(
user_id int primary key auto_increment,
username varchar(50) unique not null,
password varchar(255) not null,
email varchar(100) unique not null,
created_at datetime default(current_timestamp())
);

create table posts(
post_id int primary key auto_increment,
user_id int,
foreign key(user_id)references users(user_id),
content text not null,
created_at datetime default(current_timestamp())
);

create table comments(
comment_id int primary key auto_increment,
post_id int,
foreign key(post_id)references posts(post_id),
user_id int,
foreign key(user_id)references users(user_id)on delete cascade,
content text not null,
created_at datetime default(current_timestamp())
);

create table friends(
user_id int,
friend_id int,
primary key(user_id,friend_id),
foreign key(user_id)references users(user_id)on delete cascade,
foreign key(friend_id)references users(user_id)on delete cascade,
status varchar(20) check (status in ('pending','accepted')),
 constraint self_check check(user_id!=friend_id)
);

create table likes (
user_id int,
post_id int,
primary key(user_id,post_id),
foreign key(user_id)references users(user_id) on delete cascade,
foreign key(post_id)references posts(post_id)on delete cascade
);

INSERT INTO users (username, password, email) VALUES
('nguyenvana', 'pass123', 'ana@gmail.com'),
('lethib', 'pass123', 'bib@gmail.com'),
('tranvanc', 'pass123', 'chicc@gmail.com'),
('phamthid', 'pass123', 'dudu@gmail.com'),
('hoangvane', 'pass123', 'eeve@gmail.com'),
('vuthif', 'pass123', 'fff@gmail.com'),
('dangvang', 'pass123', 'ggg@gmail.com'),
('buithih', 'pass123', 'hhh@gmail.com'),
('domanhi', 'pass123', 'iii@gmail.com'),
('ngothanhj', 'pass123', 'jjj@gmail.com'),
('lygiahan', 'pass123', 'hanhan@gmail.com'),
('truongvink', 'pass123', 'kyky@gmail.com'),
('vothisau', 'pass123', 'sauv@gmail.com'),
('nguyentrai', 'pass123', 'train@gmail.com'),
('tranhungdao', 'pass123', 'daot@gmail.com'),
('leloi', 'pass123', 'loil@gmail.com'),
('quangtrung', 'pass123', 'trungq@gmail.com'),
('minhmang', 'pass123', 'mangm@gmail.com'),
('thieutri', 'pass123', 'trit@gmail.com'),
('tuduc', 'pass123', 'duct@gmail.com');

INSERT INTO posts (user_id, content) VALUES
(1, 'Hôm nay trời đẹp quá!'),
(2, 'Đang học SQL cơ bản.'),
(3, 'Ai đi cafe không?'),
(4, 'Chúc mọi người buổi sáng tốt lành.'),
(5, 'Mới mua cái laptop mới xịn quá.'),
(6, 'Review phim mới ra rạp hôm nay.'),
(7, 'Công thức làm bánh mì tại nhà.'),
(8, 'Cần tìm bạn tập gym chung.'),
(9, 'Ảnh du lịch Đà Lạt tuần trước.'),
(10, 'Code lỗi hoài buồn quá.'),
(11, 'Mèo nhà mình mới đẻ 3 con.'),
(12, 'Tuyển dụng lập trình viên Java.'),
(13, 'Chia sẻ kinh nghiệm phỏng vấn.'),
(14, 'Nhạc Trịnh nghe thật chill.'),
(15, 'Sách hay nên đọc cuối tuần.'),
(16, 'Kết quả trận bóng đêm qua.'),
(17, 'Làm sao để dậy sớm?'),
(18, 'Món ngon mỗi ngày: Bún chả.'),
(19, 'Cảnh hoàng hôn trên biển.'),
(20, 'Happy Birthday to me!');

INSERT INTO comments (post_id, user_id, content) VALUES
(1, 2, 'Đúng vậy, nắng rất đẹp.'),
(1, 3, 'Đi chơi thôi nào!'),
(2, 4, 'Cố lên bạn ơi, SQL dễ mà.'),
(2, 5, 'Cần tài liệu không mình gửi cho.'),
(3, 1, 'Khu vực nào thế?'),
(4, 6, 'Chào buổi sáng bạn nhé.'),
(5, 7, 'Macbook hay Dell thế bạn?'),
(6, 8, 'Phim này xem hơi phí tiền.'),
(7, 9, 'Cho mình xin công thức chi tiết nha.'),
(9, 10, 'Đà Lạt mùa này có lạnh không?'),
(10, 11, 'Reset máy là hết lỗi nha.'),
(11, 12, 'Gửi ảnh mèo xem với.'),
(13, 14, 'Rất hữu ích, cảm ơn bạn.'),
(15, 1, 'Tên sách là gì vậy?'),
(16, 2, 'Trận đấu kịch tính thật sự.'),
(17, 3, 'Đặt 10 cái báo thức đi.'),
(18, 4, 'Nhìn thèm quá.'),
(19, 5, 'Chụp bằng điện thoại gì mà nét thế?'),
(20, 6, 'Chúc mừng sinh nhật nha!'),
(20, 7, 'Tuổi mới thành công nha bạn.');

INSERT INTO friends (user_id, friend_id, status) VALUES
(1, 2, 'accepted'),
(1, 3, 'accepted'),
(1, 4, 'pending'),
(2, 3, 'accepted'),
(2, 5, 'pending'),
(3, 6, 'accepted'),
(4, 5, 'accepted'),
(4, 7, 'pending'),
(5, 8, 'accepted'),
(6, 9, 'pending'),
(7, 10, 'accepted'),
(8, 11, 'accepted'),
(9, 12, 'pending'),
(10, 13, 'accepted'),
(11, 14, 'accepted'),
(12, 15, 'pending'),
(13, 16, 'accepted'),
(14, 17, 'accepted'),
(15, 18, 'pending'),
(19, 20, 'accepted');

INSERT INTO likes (user_id, post_id) VALUES
(1, 2), 
(1, 5), 
(1, 10),
(2, 1), 
(2, 3), 
(2, 15),
(3, 1), 
(3, 2), 
(3, 20),
(4, 4), 
(4, 18),
(5, 5), 
(5, 19),
(6, 6), 
(6, 20),
(7, 7), 
(7, 1),
(8, 8), 
(8, 9),
(10, 10), 
(11, 11),
(15, 20), 
(20, 20);
 
create or replace view vw_UserInfo as
select user_id,username,email,created_at
from users;

select * from  vw_UserInfo;

create or replace view vw_PostStatistics as
select p.post_id,p.content,u.username, count(distinct l.user_id) as total_like, count(distinct c.comment_id)as total_comment
from posts as p 
left join likes as l 
on p.post_id = l.post_id
left join comments as c
on p.post_id = c.post_id
inner join users as u
on u.user_id = p.user_id
group by p.post_id,p.content;

select * from vw_PostStatistics;

delimiter //
create procedure sp_AddUser(
	in p_username varchar(50),
    in p_password varchar(255),
    in p_email varchar(100),
    out p_ann varchar(100)
)
begin
	if 
    p_email in (select email from users
    where email is not null)  then 
    set p_ann = 'Email đã được sử dụng';
    
    elseif 
    p_username in (select username from users 
    where username is not null) then 
    set p_ann = 'Username đã được sử dụng';
    
    else
    insert into users (username, password, email)
    values
    (p_username,p_password,p_email);
    set p_ann = 'Đã thêm thành công';
    end if;
    select * from users;
end
// delimiter ;

set @ann = '';
call sp_AddUser('admin1234','admin1234','ana@gmail.com',@ann);
select @ann;
call sp_AddUser('admin123436','admin1234','admin@gmail.com',@ann);
select @ann;

delimiter //
create procedure sp_CreatePost(
	in p_user_id int,
    in p_content text,
    out p_ann int
)
begin
	declare sve int;
	insert into posts (user_id, content)
    values
    (p_user_id,p_content);
    select post_id into sve
    from posts 
    order by post_id desc
    limit 1;
    set p_ann = sve;
    select * from posts;
end
// delimiter ;
set @ann = '';
call sp_CreatePost(2,'Loài bò thực sự biêt bay?',@ann);
select @ann;

delimiter // 
create procedure sp_GetFriends(
	in p_user_id int,
	in p_limit int,
	in p_offset int
)
begin
	select u.username,u.email,f.status
    from users  as u inner join friends as f
    on u.user_id = f.friend_id
    where f.status = 'Accepted'
    limit p_limit offset p_offset;
end
// delimiter ;

call sp_GetFriends(1,5,0);

create index idx_post_created_at on posts(created_at);
