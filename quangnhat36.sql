-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 15, 2026 lúc 04:38 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ecommerce`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Điện thoại'),
(2, 'Laptop'),
(3, 'Phụ kiện'),
(4, 'Tablet'),
(5, 'Đồng hồ'),
(6, 'Camera'),
(7, 'Tivi'),
(8, 'Loa'),
(9, 'Gaming'),
(10, 'Gia dụng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`customer_id`, `user_id`, `full_name`, `phone`, `address`) VALUES
(1, 1, 'Nguyen A', '0901', 'Hue'),
(2, 2, 'Nguyen B', '0902', 'Hue'),
(3, 3, 'Nguyen C', '0903', 'Hue'),
(4, 4, 'Nguyen D', '0904', 'Hue'),
(5, 5, 'Nguyen E', '0905', 'Hue'),
(6, 6, 'Nguyen F', '0906', 'Hue'),
(7, 7, 'Nguyen G', '0907', 'Hue'),
(8, 8, 'Nguyen H', '0908', 'Hue'),
(9, 9, 'Nguyen I', '0909', 'Hue'),
(10, 10, 'Admin', '0910', 'Hue');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orderdetails`
--

CREATE TABLE `orderdetails` (
  `order_detail_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orderdetails`
--

INSERT INTO `orderdetails` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 20000000.00),
(2, 2, 2, 1, 18000000.00),
(3, 3, 3, 1, 25000000.00),
(4, 4, 4, 1, 22000000.00),
(5, 5, 5, 2, 500000.00),
(6, 6, 6, 1, 300000.00),
(7, 7, 7, 1, 15000000.00),
(8, 8, 8, 1, 8000000.00),
(9, 9, 9, 1, 12000000.00),
(10, 10, 10, 1, 10000000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `status` enum('pending','confirmed','shipping','delivered','cancelled') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `created_at`, `status`) VALUES
(1, 1, '2025-03-01 00:00:00', 'delivered'),
(2, 2, '2025-03-05 00:00:00', 'delivered'),
(3, 3, '2025-03-10 00:00:00', 'delivered'),
(4, 4, '2025-03-12 00:00:00', 'cancelled'),
(5, 5, '2025-03-15 00:00:00', 'delivered'),
(6, 6, '2025-03-18 00:00:00', 'shipping'),
(7, 7, '2025-03-20 00:00:00', 'confirmed'),
(8, 8, '2025-03-22 00:00:00', 'delivered'),
(9, 9, '2025-03-25 00:00:00', 'cancelled'),
(10, 1, '2025-03-28 00:00:00', 'delivered');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('visible','hidden') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `status`) VALUES
(1, 1, 'iPhone 13', NULL, 20000000.00, 4, NULL, 'visible'),
(2, 1, 'Samsung S22', NULL, 18000000.00, 7, NULL, 'visible'),
(3, 2, 'Macbook Air', NULL, 25000000.00, 14, NULL, 'visible'),
(4, 2, 'Dell XPS', NULL, 22000000.00, 7, NULL, 'visible'),
(5, 3, 'Tai nghe', NULL, 500000.00, 48, NULL, 'visible'),
(6, 3, 'Chuột', NULL, 300000.00, 40, NULL, 'visible'),
(7, 4, 'iPad', NULL, 15000000.00, 9, NULL, 'visible'),
(8, 5, 'Apple Watch', NULL, 8000000.00, 5, NULL, 'visible'),
(9, 6, 'Camera Sony', NULL, 12000000.00, 3, NULL, 'visible'),
(10, 7, 'Tivi LG', NULL, 10000000.00, 19, NULL, 'visible');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `role` enum('admin','customer') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `created_at`, `role`) VALUES
(1, 'u1', 'u1@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(2, 'u2', 'u2@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(3, 'u3', 'u3@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(4, 'u4', 'u4@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(5, 'u5', 'u5@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(6, 'u6', 'u6@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(7, 'u7', 'u7@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(8, 'u8', 'u8@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(9, 'u9', 'u9@mail.com', '123', '2026-04-15 09:38:12', 'customer'),
(10, 'admin', 'admin@mail.com', '123', '2026-04-15 09:38:12', 'admin');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Các ràng buộc cho bảng `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
