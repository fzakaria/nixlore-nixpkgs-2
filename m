From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php80Packages.composer: 2.3.5 -> 2.3.7
Date: Fri, 10 Jun 2022 11:16:41 +0000
Message-ID: <177163.patch.66756aeab9f7@nixpkgs.nixlore.dev>
In-Reply-To: <177163@nixpkgs.nixlore.dev>
References: <177163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177163/commits/66756aeab9f783d1c1dc3f70257b6f005992dfcc
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/composer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index a046f345dbe3..c153aa531409 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,14 +1,14 @@
 { mkDerivation, fetchurl, makeWrapper, unzip, lib, php }:
 let
   pname = "composer";
-  version = "2.3.5";
+  version = "2.3.7";
 in
 mkDerivation {
   inherit pname version;
 
   src = fetchurl {
     url = "https://getcomposer.org/download/${version}/composer.phar";
-    sha256 = "sha256-OztaiZwGpGrsKAcnvfUKrRQzT2vEBDbqdrB7ZQhw2PQ=";
+    sha256 = "sha256-Py1GeH1RBw+SK/mRqggyRWb3JvGGB2wqXk6LAajqP9A=";
   };
 
   dontUnpack = true;
