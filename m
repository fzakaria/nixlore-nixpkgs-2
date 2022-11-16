From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] libressl_3_5: 3.5.3 -> 3.5.4
Date: Wed, 16 Nov 2022 14:03:47 +0000
Message-ID: <201493.patch.555b4c93fd86@nixpkgs.nixlore.dev>
In-Reply-To: <201493@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493/commits/555b4c93fd866b7bce58f70bec317cc76f44aa0f
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release includes a security fix. Release notes:
https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-3.5.4-relnotes.txt

(cherry picked from commit cae86017b1e51d60c828b0cbcae9b52104dddde1)
---
 pkgs/development/libraries/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index ce5b2be990b2..2ee9601fcbb7 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -90,8 +90,8 @@ in {
   };
 
   libressl_3_5 = generic {
-    version = "3.5.3";
-    hash = "sha256-OrXl6u9pziDGsXDuZNeFtCI19I8uYrCV/KXXtmcriyg=";
+    version = "3.5.4";
+    hash = "sha256-A3naE0Si9xrUpOO+MO+dgu7N3Of43CrmZjGh3+FDQ6w=";
 
     patches = [
       # Fix endianness detection on aarch64-darwin, issue #181187
