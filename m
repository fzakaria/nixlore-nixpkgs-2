From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] php.packages.grumphp: 1.8.1 -> 1.15.0
Date: Sat, 24 Dec 2022 18:36:32 +0000
Message-ID: <207605.patch.7383933b8716@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/7383933b87161cfabbbf805510f2dcb62e93e025
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/grumphp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index eb74c5ad0419..b2d319d7f404 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -1,11 +1,12 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
+
 mkDerivation rec {
   pname = "grumphp";
-  version = "1.8.1";
+  version = "1.15.0";
 
   src = fetchurl {
     url = "https://github.com/phpro/${pname}/releases/download/v${version}/${pname}.phar";
-    sha256 = "sha256-3XPMyH2F3ZfRr8DmvlBY3Z6uolhaRraQxwKIskIwPq8=";
+    sha256 = "sha256-EqzJb7DYZb7PnebErLVI/EZLxj0m26cniZlsu1feif0=";
   };
 
   dontUnpack = true;
@@ -22,6 +23,7 @@ mkDerivation rec {
   '';
 
   meta = with lib; {
+    changelog = "https://github.com/phpro/grumphp/releases/tag/v${version}";
     description = "A PHP code-quality tool";
     homepage = "https://github.com/phpro/grumphp";
     license = licenses.mit;
