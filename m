From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dosbox-staging: discard redundant option
Date: Sat, 09 Oct 2021 00:09:47 +0000
Message-ID: <141044.patch.076ce97202d8@nixpkgs.nixlore.dev>
In-Reply-To: <141044@nixpkgs.nixlore.dev>
References: <141044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141044/commits/076ce97202d8544c33e9545cea6503e21cb063c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 2fc2c17423e8..5ee1657acdec 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -22,7 +22,6 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ gtest meson ninja pkg-config ];
   buildInputs = [ alsa-lib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
 
-  enableParallelBuilding = true;
   hardeningDisable = [ "format" ];
 
   mesonFlags = [
