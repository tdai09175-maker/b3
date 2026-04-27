create database book3;

use book3;

create table author(
author_id int primary key auto_increment,
full_name char(50) not null unique,
birth_year date,
nationality char(50)
);

create table book(
id int primary key auto_increment,
book_name char(50) not null,
category char(50) not null,
author_id int,
price decimal(10,2) not null check(price>0),
publish_year year,

foreign key(author_id) references author(author_id)
);

create table custommer(
id int auto_increment primary key,
full_name char(50) not null,
email char(50) not null unique,
phone int  not null unique,
registration_date datetime default current_timestamp
);

insert into author(full_name,birth_year,nationality) values
('Thanh Dai','2007-04-30','VietNam'),
('Thanh Sang','2007-04-05','VietNam'),
('Tjj','2007-04-20','Japan');

insert into book(book_name,category,price,publish_year) values
('lam giau','trinh tham',100,2010),
('lam ngheo','trinh tham',200,2019),
('an bam','trinh tham',2900000,2026),
('an truc','trinh tham',2400000,2026),
('an hanhf','dao duc',2700000,2018),
('an dap','trinh tham',2600000,2023),
('an com','trinh tham',400,2016),
('an thit','trinh tham',2500000,2010);

insert into custommer(full_name,email,phone) values
('Dai','phamthanhdai@gmail.com',0969999999),
('Hao','thanhdai@gmail.com',0929955999),
('Dat','phamdai@gmail.com',0998999999),
('Bua','dai@l.com',0996699999),
('Hai','thanh@gmail.com',0959999999);

select * from book 
where category = 'trinh tham' and
price <100000;

select * from custommer
where email like '%@gmail.com';

select * from book
order by price desc
limit 3;

update book
set price = price*0.9
where publish_year<2020;

