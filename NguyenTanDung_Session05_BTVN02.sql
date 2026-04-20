use homework_ss5;
drop table restaurants_2;

create table restaurants_2(
	restaurant_id		int primary key,
    restaurant_name		varchar(255) not null,
    created_at			timestamp
);

insert into restaurants_2 (restaurant_id, restaurant_name, created_at)
values
	(1, 'Pho Ha Noi', '2024-01-01 08:00:00'),
	(2, 'Bun Bo Hue 24h', '2024-01-02 09:15:00'),
	(3, 'Com Tam Sai Gon', '2024-01-03 10:30:00'),
	(4, 'Banh Mi 79', '2024-01-04 07:45:00'),
	(5, 'Lau De 68', '2024-01-05 18:20:00'),
	(6, 'Hai San Bien Dong', '2024-01-06 19:00:00'),
	(7, 'Pizza House', '2024-01-07 11:10:00'),
	(8, 'Sushi Tokyo', '2024-01-08 12:25:00'),
	(9, 'BBQ Garden', '2024-01-09 17:50:00'),
	(10, 'Tra Sua Gong Cha', '2024-01-10 14:05:00'),
	(11, 'Cafe Trung Nguyen', '2024-01-11 08:30:00'),
	(12, 'Banh Xeo Mien Tay', '2024-01-12 13:40:00'),
	(13, 'Mi Quang Da Nang', '2024-01-13 11:55:00'),
	(14, 'Ga Ran KFC', '2024-01-14 16:10:00'),
	(15, 'Lotteria Vietnam', '2024-01-15 15:25:00');

select restaurant_name, created_at
from Restaurants_2
limit 5;
-- Lỗi kiến trúc: Dùng LIMIT mà KHÔNG có ORDER BY
-- => Không có mệnh đề neo giữ thứ tự, sẽ trả về 5 bản ghi theo thứ tự vật lý lưu trữ trên disk (không xác định).
-- => Mỗi lần refresh app, kết quả có thể khác nhau hoàn toàn, lấy ngẫu nhiên các quán cũ từ nhiều năm trước thay vì quán mới nhất.


select restaurant_name, created_at
from Restaurants_2
order by created_at desc   -- Bước 1: Sắp xếp theo ngày tạo, MỚI NHẤT lên đầu (DESC)
limit 5;                   -- Bước 2: SAU KHI đã sắp xếp, mới cắt lấy 5 bản ghi đầu tiên
                           -- => Luôn đảm bảo trả về đúng Top 5 quán mới nhất,
                           -- kết quả ổn định và nhất quán mỗi lần refresh.