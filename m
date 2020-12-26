From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] amdvlk: add dependencies git and libffi
Date: Sat, 26 Dec 2020 21:04:50 +0000
Message-ID: <107666.patch.4e7911c8457e@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/4e7911c8457e868bf8752630a6ccf54599b3bf5b
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/amdvlk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
index f6859c943642..fa76662923c6 100644
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ b/pkgs/development/libraries/amdvlk/default.nix
@@ -12,8 +12,10 @@
 , ncurses
 , openssl
 , wayland
+, libffi
 , xorg
 , zlib
+, git
 }:
 let
 
@@ -35,6 +37,7 @@ in stdenv.mkDerivation rec {
     ncurses
     openssl
     wayland
+    libffi
     xorg.libX11
     xorg.libxcb
     xorg.xcbproto
@@ -47,6 +50,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    git
     ninja
     patchelf
     perl
