From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gd: add perl for the bdftogd shebang
Date: Sun, 13 Dec 2026 20:17:14 +0000
Message-ID: <601995.patch.2f95333a278d@nixpkgs.nixlore.dev>
In-Reply-To: <601995@nixpkgs.nixlore.dev>
References: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995/commits/2f95333a278d1c6ed21da28c886fc893fd30dfd9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index a8e835c0b12a..eea12d277adf 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -6,6 +6,7 @@
   autoconf,
   automake,
   pkg-config,
+  perl,
   zlib,
   libpng,
   libjpeg,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    perl # Shebang of bin/bdftogd
     zlib
     freetype
     libpng
