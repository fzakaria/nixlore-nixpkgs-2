From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_webkitgtk:_2.37.1_=E2=86=92_2.37.90?=
Date: Sat, 05 Nov 2022 15:57:30 +0000
Message-ID: <199714.patch.154b185b3caa@nixpkgs.nixlore.dev>
In-Reply-To: <199714@nixpkgs.nixlore.dev>
References: <199714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199714/commits/154b185b3caa49ac4fdd9b3c65147c0ef8e6a3fb
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://webkitgtk.org/2022/08/19/webkitgtk2.37.90-released.html
https://github.com/WebKit/WebKit/compare/webkitgtk-2.37.1...webkitgtk-2.37.90

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
(cherry picked from commit ccc127b3dae7a632bacb4b212cd8a7eeeaef0ee8)
---
 pkgs/development/libraries/webkitgtk/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index ea51207e0e49..f45c31c451f8 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -13,7 +13,6 @@
 , pkg-config
 , gettext
 , gobject-introspection
-, libnotify
 , gnutls
 , libgcrypt
 , libgpg-error
@@ -68,7 +67,7 @@
 
 stdenv.mkDerivation rec {
   pname = "webkitgtk";
-  version = "2.37.1";
+  version = "2.37.90";
 
   outputs = [ "out" "dev" "devdoc" ];
 
@@ -76,7 +75,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/${pname}-${version}.tar.xz";
-    sha256 = "sha256-xTMmsXUfjG2j2y9L+pHBgBdViT4ofQ4fbAc0RYnUpqc=";
+    sha256 = "sha256-5VRyTvUnhJ02+3VNQrDNs5/0pscRhhtU25h0DV3mD5E=";
   };
 
   patches = lib.optionals stdenv.isLinux [
@@ -138,7 +137,6 @@ stdenv.mkDerivation rec {
     libidn
     libintl
     lcms2
-    libnotify
     libpthreadstubs
     libtasn1
     libwebp
