From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix rev and hash
Date: Wed, 23 Aug 2023 11:23:19 +0000
Message-ID: <250959.patch.07a210aff870@nixpkgs.nixlore.dev>
In-Reply-To: <250959@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959/commits/07a210aff870f40ffc66f4351834ee0122e51b9a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ultrastardx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
index dfa119fe4365f..3e13891cbdb3f 100644
--- a/pkgs/games/ultrastardx/default.nix
+++ b/pkgs/games/ultrastardx/default.nix
@@ -29,14 +29,14 @@ let
     sqlite lua zlib libX11 libGLU libGL ffmpeg_4
   ];
 
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation {
   pname = "ultrastardx";
   version = "2023.6.0";
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
-    rev = "d49e916705092f3d765d85d276b283b9e7e232a6";
-    sha256 = "0sdcz2vc8i2z50nj7zbkdpxx2mvx0m0927lfsj7d7qr0p8vkm0wa";
+    rev = "v2023.6.0";
+    sha256 = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
