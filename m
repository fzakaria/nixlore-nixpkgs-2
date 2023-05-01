From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] skia: only libGL is required
Date: Mon, 01 May 2023 12:42:40 +0000
Message-ID: <229279.patch.46be91bbdb57@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/46be91bbdb577697baccc0ac26c7a23fe31a822c
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/skia/generic.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 6ccfd2bcf8b1..0a43d1cf4b8c 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -7,11 +7,10 @@
 , harfbuzzFull
 , icu58
 , libX11
-, libglvnd
+, libGL
 , libjpeg
 , libpng
 , libwebp
-, mesa
 , ninja
 , python3
 , zlib
@@ -45,11 +44,10 @@ stdenv.mkDerivation {
     harfbuzzFull
     icu58
     libX11
-    libglvnd
+    libGL
     libjpeg
     libpng
     libwebp
-    mesa
     zlib
   ];
 
