From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] imagemagick: 7.1.0-57 -> 7.1.0-58
Date: Mon, 23 Jan 2023 03:21:27 +0000
Message-ID: <212205.patch.3a1ec4f986ae@nixpkgs.nixlore.dev>
In-Reply-To: <212205@nixpkgs.nixlore.dev>
References: <212205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212205/commits/3a1ec4f986aea79ed6b6a0c6624748f8d598fa99
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.0-57...7.1.0-58
---
 pkgs/applications/graphics/ImageMagick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index d5d64aef6d86..4172ba83b923 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -46,13 +46,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "imagemagick";
-  version = "7.1.0-57";
+  version = "7.1.0-58";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     rev = version;
-    hash = "sha256-1fFsrsrY8AAMr6miG8OPZIYaVZhtVi5kEaI/96dzip8=";
+    hash = "sha256-5I992UlZqV+LT4resz2Blvfwiejk0BL7tz0542BuxEc=";
   };
 
   outputs = [ "out" "dev" "doc" ]; # bin/ isn't really big
