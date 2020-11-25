From: "Chris Forno" <jekor@jekor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: add librsvg dependency
Date: Wed, 25 Nov 2020 03:46:11 +0000
Message-ID: <104855.patch.f2b2eb23f1d6@nixpkgs.nixlore.dev>
In-Reply-To: <104855@nixpkgs.nixlore.dev>
References: <104855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104855/commits/f2b2eb23f1d600de0a008ee3d965e3f62871f975
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some vips operations on SVG files require librsvg.
---
 pkgs/tools/graphics/vips/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
index c85e89581243..2e745fc1a7c9 100644
--- a/pkgs/tools/graphics/vips/default.nix
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -13,6 +13,7 @@
 , libgsf
 , libexif
 , libheif
+, librsvg
 , ApplicationServices
 , python27
 , libpng
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     libexif
     libheif
     libpng
+    librsvg
     python27
     libpng
     expat
