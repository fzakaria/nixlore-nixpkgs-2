From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] php.packages.phing: update `src` url
Date: Sat, 24 Dec 2022 18:36:34 +0000
Message-ID: <207605.patch.d3f87fcff625@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/d3f87fcff625235cdf2b2f914fee7a332bbe68bb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be automatically updated with `nix-update`
---
 pkgs/development/php-packages/phing/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/phing/default.nix b/pkgs/development/php-packages/phing/default.nix
index 8b9dbd12254e..390904724e7b 100644
--- a/pkgs/development/php-packages/phing/default.nix
+++ b/pkgs/development/php-packages/phing/default.nix
@@ -1,4 +1,5 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
+
 let
   pname = "phing";
   version = "2.17.4";
@@ -7,7 +8,7 @@ mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://www.phing.info/get/phing-${version}.phar";
+    url = "https://github.com/phingofficial/phing/releases/download/v${version}/phing-${version}.phar";
     sha256 = "sha256-3QZsl5QJkFX5Z4RovMtw2ELCp8Zl4xiZsIBikakJ474=";
   };
 
