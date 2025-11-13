-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : jeu. 13 nov. 2025 à 18:38
-- Version du serveur : 8.0.31
-- Version de PHP : 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `simple_ecom`
--

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','cancelled') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total`, `status`, `created_at`) VALUES
(1, 1, '659.97', 'pending', '2025-11-07 09:43:46'),
(2, 1, '120.00', 'pending', '2025-11-09 20:28:11'),
(3, 1, '119.97', 'pending', '2025-11-11 08:04:53'),
(4, 3, '240.00', 'pending', '2025-11-13 08:41:07'),
(5, 3, '15.99', 'pending', '2025-11-13 09:13:26'),
(6, 3, '65.89', 'pending', '2025-11-13 09:22:45'),
(7, 3, '49.90', 'pending', '2025-11-13 09:23:18'),
(8, 3, '49.90', 'pending', '2025-11-13 09:23:44'),
(9, 3, '65.89', 'pending', '2025-11-13 09:29:41'),
(10, 3, '31.98', 'pending', '2025-11-13 14:42:22');

-- --------------------------------------------------------

--
-- Structure de la table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 3, 1, '120.00'),
(2, 1, 4, 3, '59.99'),
(3, 1, 13, 3, '120.00'),
(4, 2, 3, 1, '120.00'),
(5, 3, 5, 3, '39.99'),
(6, 4, 3, 2, '120.00'),
(7, 5, 1, 1, '15.99'),
(8, 6, 1, 1, '15.99'),
(9, 6, 2, 1, '49.90'),
(10, 7, 2, 1, '49.90'),
(11, 8, 2, 1, '49.90'),
(12, 9, 2, 1, '49.90'),
(13, 9, 1, 1, '15.99'),
(14, 10, 1, 2, '15.99');

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `stock` int DEFAULT '10',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `image`, `created_at`, `stock`) VALUES
(1, 'T-shirt', 'Cool cotton T-shirt', '15.99', 'tshirt.jpg', '2025-11-07 08:43:09', 5),
(2, 'Shoes', 'Running shoes', '49.90', 'shoes.jpg', '2025-11-07 08:43:09', 6),
(3, 'Watch', 'Elegant wrist watch', '120.00', 'watch.jpg', '2025-11-07 08:43:09', 6),
(4, 'Headphones', 'Wireless headphones', '59.99', 'headphones.jpg', '2025-11-07 08:43:09', 7),
(5, 'Bag', 'Leather backpack', '39.99', 'bag.jpg', '2025-11-07 08:43:09', 7),
(6, 'T-shirt', 'Cool cotton T-shirt', '15.99', 'tshirt.jpg', '2025-11-07 08:48:04', 10),
(7, 'Shoes', 'Running shoes', '49.90', 'shoes.jpg', '2025-11-07 08:48:04', 10),
(8, 'Watch', 'Elegant wrist watch', '120.00', 'watch.jpg', '2025-11-07 08:48:04', 10),
(9, 'Headphones', 'Wireless headphones', '59.99', 'headphones.jpg', '2025-11-07 08:48:04', 10),
(10, 'Bag', 'Leather backpack', '39.99', 'bag.jpg', '2025-11-07 08:48:04', 10),
(11, 'T-shirt', 'Cool cotton T-shirt', '15.99', 'tshirt.jpg', '2025-11-07 08:49:45', 10),
(12, 'Shoes', 'Running shoes', '49.90', 'shoes.jpg', '2025-11-07 08:49:45', 10),
(13, 'Watch', 'Elegant wrist watch', '120.00', 'watch.jpg', '2025-11-07 08:49:45', 7),
(14, 'Headphones', 'Wireless headphones', '59.99', 'headphones.jpg', '2025-11-07 08:49:45', 3),
(15, 'Bag', 'Leather backpack', '39.99', 'bag.jpg', '2025-11-07 08:49:45', 16);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('customer','admin') COLLATE utf8mb4_general_ci DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Hmida', 'hmida115@gmail.com', '$2y$10$IoRktw.Lgh9HYSKvOZ91D.7i3LLqRpCQSuauwk1UNaV8y9SEChwUq', 'customer', '2025-11-07 09:20:33'),
(2, 'rbandazz', 'hmidax115sq@gmail.com', '$2y$10$i6l.cLx0opC3DUrR7Ca1r.AFc3sLUhW7W/esoBSTIG2v19FS3zHnG', 'admin', '2025-11-07 21:22:59'),
(3, 'doha bouharia', 'bouhadoha30@gmail.ma', '$2y$10$63tm26ouL8ULFCOv/DGvyeA6dlAgD9hnZJJcDD6fxvDOZGi/VzOXO', 'customer', '2025-11-13 08:39:48');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
