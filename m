From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_modemmanager:_1.18.8_=E2=86=92_1.18.10?=
Date: Thu, 12 May 2022 19:25:41 +0000
Message-ID: <172742.patch.86ea7505dca6@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742/commits/86ea7505dca6b42e7b70baedeb73fc51dc197c51
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/modemmanager-devel/2022-June/009304.html
---
 pkgs/tools/networking/modemmanager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
index 6abef47ca396..76459d6d82d0 100644
--- a/pkgs/tools/networking/modemmanager/default.nix
+++ b/pkgs/tools/networking/modemmanager/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "modemmanager";
-  version = "1.18.8";
+  version = "1.18.10";
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/ModemManager/ModemManager-${version}.tar.xz";
-    sha256 = "sha256-4w38Y6Tlk7s7e6VVNGw+3Dx+EdTWLvzeUaxDjvRBsCA=";
+    sha256 = "sha256-FiVfginu6y3+y43RNwNg1G8QFeyF5vulwcvZ9DcdZes=";
   };
 
   nativeBuildInputs = [ vala gobject-introspection gettext pkg-config ];
