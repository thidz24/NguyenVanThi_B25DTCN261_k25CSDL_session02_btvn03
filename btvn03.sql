create database orders_list;
use orders_list;
CREATE TABLE CUSTOMERS (
    customerId INT PRIMARY KEY AUTO_INCREMENT,
    fullName VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);
create table orders(
	orderId int primary key,
    orderDay date default (current_date),
    orderTotalPrice decimal(10,2) check(orderTotalPrice > 0),
    customerId int not null,
    foreign key (customerId) references CUSTOMERS(customerId) 
)