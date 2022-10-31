From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_php.packages.psalm:_4.25.0_=E2=86=92_4.29.0?=
Date: Mon, 31 Oct 2022 17:17:39 +0000
Message-ID: <198811.patch.204fa120175d@nixpkgs.nixlore.dev>
In-Reply-To: <198811@nixpkgs.nixlore.dev>
References: <198811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198811/commits/204fa120175de74d7d673571054f98d71526187b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vimeo/psalm/releases/tag/4.26.0
https://github.com/vimeo/psalm/releases/tag/4.27.0
https://github.com/vimeo/psalm/releases/tag/4.28.0
https://github.com/vimeo/psalm/releases/tag/4.29.0
---
 pkgs/development/php-packages/psalm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index e3f291452628..f092d1a8b199 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -1,14 +1,14 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
 let
   pname = "psalm";
-  version = "4.25.0";
+  version = "4.29.0";
 in
 mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://github.com/vimeo/psalm/releases/download/v${version}/psalm.phar";
-    sha256 = "sha256-bEv9YzBycN+fs3DeAU/QpuOvsmUFLgrltGEe2KuUM0c=";
+    url = "https://github.com/vimeo/psalm/releases/download/${version}/psalm.phar";
+    sha256 = "q+OjEPNAPwSjtnbfBynbbJy3WDITr01ci8O74BMO0Og=";
   };
 
   dontUnpack = true;
