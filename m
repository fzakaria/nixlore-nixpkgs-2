From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dosbox-staging: rename pkgconfig to pkg-config
Date: Sat, 09 Oct 2021 00:09:45 +0000
Message-ID: <141044.patch.d9a3ddd2f6b0@nixpkgs.nixlore.dev>
In-Reply-To: <141044@nixpkgs.nixlore.dev>
References: <141044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141044/commits/d9a3ddd2f6b0df72f80def7af95e04e70b9a8ad1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index f00ff4f104e8..6301f4103230 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, writeShellScript
-, gtest, meson, ninja, pkgconfig
+, gtest, meson, ninja, pkg-config
 , alsaLib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
 }:
 
@@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
     sha256 = "07jwmmm1bhfxavlhl854cj8l5iy5hqx5hpwkkjbcwqg7yh9jfs2x";
   };
 
-  nativeBuildInputs = [ gtest meson ninja pkgconfig ];
+  nativeBuildInputs = [ gtest meson ninja pkg-config ];
   buildInputs = [ alsaLib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
 
   enableParallelBuilding = true;
