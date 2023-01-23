From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Added to toplevel
Date: Mon, 23 Jan 2023 11:25:27 +0000
Message-ID: <212249.patch.2a2c7ac9f067@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/2a2c7ac9f0672adfed0aa6305294d516280160e3
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 45baedbbbd65..19e5d4ae9fd6 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -174,6 +174,10 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     grumphp = callPackage ../development/php-packages/grumphp { };
 
+    n98-magerun = callPackage ../development/php-packages/n98-magerun { };
+
+    n98-magerun2 = callPackage ../development/php-packages/n98-magerun2 { };
+
     phan = callPackage ../development/php-packages/phan { };
 
     phing = callPackage ../development/php-packages/phing { };
