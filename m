From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_image: 2.0.5 -> 2.6.2
Date: Sun, 21 Aug 2022 04:32:37 +0000
Message-ID: <187685.patch.241e99f57a35@nixpkgs.nixlore.dev>
In-Reply-To: <187685@nixpkgs.nixlore.dev>
References: <187685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187685/commits/241e99f57a351364200a89e4db260c37b2887fee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2_image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/SDL2_image/default.nix b/pkgs/development/libraries/SDL2_image/default.nix
index 4ff02ffb7b2e..ec388d21d95c 100644
--- a/pkgs/development/libraries/SDL2_image/default.nix
+++ b/pkgs/development/libraries/SDL2_image/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "SDL2_image";
-  version = "2.0.5";
+  version = "2.6.2";
 
   src = fetchurl {
     url = "https://www.libsdl.org/projects/SDL_image/release/${pname}-${version}.tar.gz";
-    sha256 = "1l0864kas9cwpp2d32yxl81g98lx40dhbdp03dz7sbv84vhgdmdx";
+    sha256 = "sha256-SDVftNjQC6xjnNHE9KdmHEr+8sISr2CzQOBrcFmBR3c=";
   };
 
   nativeBuildInputs = [ pkg-config ];
