-- Phân tích lỗi theo Execution Order
-- FROM : lấy bảng dữ liệu.
-- WHERE : lọc từng dòng trước khi gom nhóm.
-- GROUP BY : gom nhóm theo khóa.
-- HAVING : lọc sau khi đã gom nhóm và tính toán hàm tổng hợp.
-- SELECT : chọn cột/hàm tổng hợp để hiển thị.

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;