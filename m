From: "Malte" <3236302+malte-christian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gd: enable AVIF support
Date: Tue, 08 Feb 2022 19:28:05 +0000
Message-ID: <158698.patch.6ebfc914b252@nixpkgs.nixlore.dev>
In-Reply-To: <158698@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698/commits/6ebfc914b2529c77c3701395b8263c758847af85
X-GitHub-Login: malte-christian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index cd971b291b98..f4ed790fa4ad 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -9,6 +9,7 @@
 , libwebp ? null
 , libtiff ? null
 , libXpm ? null
+, libavif ? null
 , fontconfig
 , freetype
 }:
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake pkg-config ];
 
   buildInputs = [ zlib fontconfig freetype ];
-  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm ];
+  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm libavif ];
 
   outputs = [ "bin" "dev" "out" ];
 
