From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theme-obsidian2: 2.14 -> 2.15
Date: Thu, 01 Oct 2020 17:08:54 +0000
Message-ID: <99307.patch.bdf0ed3b87a7@nixpkgs.nixlore.dev>
In-Reply-To: <99307@nixpkgs.nixlore.dev>
References: <99307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99307/commits/bdf0ed3b87a73545b2d75320e33316d0dbb4985f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/obsidian2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/obsidian2/default.nix b/pkgs/data/themes/obsidian2/default.nix
index cb6cd686aca5..cb2660ed058c 100644
--- a/pkgs/data/themes/obsidian2/default.nix
+++ b/pkgs/data/themes/obsidian2/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "theme-obsidian2";
-  version = "2.14";
+  version = "2.15";
 
   src = fetchurl {
     url = "https://github.com/madmaxms/theme-obsidian-2/releases/download/v${version}/obsidian-2-theme.tar.xz";
-    sha256 = "0q713s6fwdvbiirzkm91y9xdpc7x7ay432km0fx90vn4s24p718y";
+    sha256 = "1d6h8jsg8r1jbv2izshhpvlwsrwpi2f2dm461kr1zpwcw5glf9jx";
   };
 
   sourceRoot = ".";
