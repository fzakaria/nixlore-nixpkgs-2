From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iortcw: use libjpeg_original instead of libjpeg_turbo
Date: Thu, 12 Nov 2020 02:55:11 +0000
Message-ID: <103537.patch.3829eeb05202@nixpkgs.nixlore.dev>
In-Reply-To: <103537@nixpkgs.nixlore.dev>
References: <103537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103537/commits/3829eeb05202a40b3bd7f914abc0a246db0d4bf7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/iortcw/sp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/iortcw/sp.nix b/pkgs/games/iortcw/sp.nix
index 71144ad0eb85..dbfd66973caf 100644
--- a/pkgs/games/iortcw/sp.nix
+++ b/pkgs/games/iortcw/sp.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, opusfile, libogg, SDL2, openal, freetype
-, libjpeg, curl, makeWrapper }:
+, libjpeg_original, curl, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "iortcw-sp";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   installTargets = [ "copyfiles" ];
 
   buildInputs = [
-    opusfile libogg SDL2 freetype libjpeg openal curl
+    opusfile libogg SDL2 freetype libjpeg_original openal curl
   ];
   nativeBuildInputs = [ makeWrapper ];
 
