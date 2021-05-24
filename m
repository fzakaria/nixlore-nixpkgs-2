From: "alexandre-lavoie" <alexandre.lavoie00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] corsix-th: Removed trailing whitespace.
Date: Mon, 24 May 2021 18:57:41 +0000
Message-ID: <124286.patch.183e4e39d8f8@nixpkgs.nixlore.dev>
In-Reply-To: <124286@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286/commits/183e4e39d8f833fd990257158027db29d18014d0
X-GitHub-Login: alexandre-lavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/corsix-th/anim-view.nix  |  2 +-
 pkgs/games/corsix-th/corsix-th.nix  | 12 ++++++------
 pkgs/games/corsix-th/level-edit.nix |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/corsix-th/anim-view.nix b/pkgs/games/corsix-th/anim-view.nix
index b32b872ee12c..b482ef2eff82 100644
--- a/pkgs/games/corsix-th/anim-view.nix
+++ b/pkgs/games/corsix-th/anim-view.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     ];
 
     buildInputs = [ wxGTK30 ];
-    
+
     cmakeFlags = [
         "-DBUILD_CORSIXTH=OFF"
         "-DBUILD_ANIMVIEW=ON"
diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
index dc039be7ee93..52ced864bac7 100644
--- a/pkgs/games/corsix-th/corsix-th.nix
+++ b/pkgs/games/corsix-th/corsix-th.nix
@@ -11,13 +11,13 @@ let
         packageDir = "${lua.env.outPath}/lib/lua/5.3";
     };
 
-    SDL2_mixer_fluid = if audioSupport then SDL2_mixer.overrideAttrs(old: rec { 
-        configureFlags = old.configureFlags ++ [ 
+    SDL2_mixer_fluid = if audioSupport then SDL2_mixer.overrideAttrs(old: rec {
+        configureFlags = old.configureFlags ++ [
             " --enable-music-midi-fluidsynth-shared"
             " --disable-music-midi-timidity"
-        ]; 
+        ];
     }) else null;
-in 
+in
 stdenv.mkDerivation rec {
     inherit version;
 
@@ -41,8 +41,8 @@ stdenv.mkDerivation rec {
         ++ optional buildDocs doxygen
         ++ optional enableUnitTests catch2
     ;
-    
-    cmakeFlags = [ 
+
+    cmakeFlags = [
         "-DLUA_DIR=${lua.env.outPath}"
         "-DLUA_PACKAGES_DIR=${lua.packageDir}"
         "-DSDL_LIBRARY=${SDL2.outPath}/lib/libSDL2.so"
diff --git a/pkgs/games/corsix-th/level-edit.nix b/pkgs/games/corsix-th/level-edit.nix
index d70d9ff6e97c..26898219ca82 100644
--- a/pkgs/games/corsix-th/level-edit.nix
+++ b/pkgs/games/corsix-th/level-edit.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
         makeWrapper ${openjdk11}/bin/java $out/bin/${pname} \
             --add-flags "-jar $out/share/java/LevelEdit.jar" \
             --prefix PATH : "$wrappedPath"
-    ''; 
+    '';
 
     meta = with lib; {
         description = "Open source clone of Theme Hospital";
