From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update pkgs/development/php-packages/composer/default.nix
Date: Fri, 04 Feb 2022 09:39:47 +0000
Message-ID: <158098.patch.e22719eeabdd@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098/commits/e22719eeabddb444f089c3ced892e7802cba1191
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/php-packages/composer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index e8438c605375..6a07bdcba8be 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -5,7 +5,7 @@ mkDerivation rec {
   version = "2.2.7";
 
   src = fetchurl {
-    url = "https://github.com/${pname}/${pname}/releases/download/${version}/composer.phar";
+    url = "https://github.com/composer/composer/releases/download/${version}/composer.phar";
     sha256 = "sha256-EAQN7WY1QZkO74zh9vpEyztKR+FF77jp5ZkHoVBoAz0=";
   };
 
