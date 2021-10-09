From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dosbox-staging: rename alsaLib to alsa-lib
Date: Sat, 09 Oct 2021 00:09:46 +0000
Message-ID: <141044.patch.28efdf72da71@nixpkgs.nixlore.dev>
In-Reply-To: <141044@nixpkgs.nixlore.dev>
References: <141044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141044/commits/28efdf72da7128aa8503ed99311a128f41041e14
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 6301f4103230..2fc2c17423e8 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitHub, writeShellScript
 , gtest, meson, ninja, pkg-config
-, alsaLib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
+, alsa-lib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
 }:
 
 let
@@ -20,7 +20,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ gtest meson ninja pkg-config ];
-  buildInputs = [ alsaLib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
+  buildInputs = [ alsa-lib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
 
   enableParallelBuilding = true;
   hardeningDisable = [ "format" ];
