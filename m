From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: 7.1.0-49 -> 7.1.0-50
Date: Sun, 09 Oct 2022 10:02:22 +0000
Message-ID: <195211.patch.8b5b0e23fe74@nixpkgs.nixlore.dev>
In-Reply-To: <195211@nixpkgs.nixlore.dev>
References: <195211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195211/commits/8b5b0e23fe745e42c8cfe321cb8cfe9f8c1b8a4e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ImageMagick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 8c7e3f2c4aa0..225d12ffc0a1 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -46,13 +46,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "imagemagick";
-  version = "7.1.0-49";
+  version = "7.1.0-50";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     rev = version;
-    hash = "sha256-5EbmAPEUPFMY8VDJmXfcFuUzFI0xVw7fpVteSI9gotg=";
+    hash = "sha256-L5IiqHa776i7O6iw6Rj1CJOjsEIUDGjAxwpzhgzGdtE=";
   };
 
   outputs = [ "out" "dev" "doc" ]; # bin/ isn't really big
