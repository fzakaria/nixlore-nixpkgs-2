From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-git: fix strict eval
Date: Mon, 16 Aug 2021 02:00:56 +0000
Message-ID: <134281.patch.a23758a0da00@nixpkgs.nixlore.dev>
In-Reply-To: <134281@nixpkgs.nixlore.dev>
References: <134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134281/commits/a23758a0da002667f98bbe61a30e8e92199de9c6
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libudev is an alias to udev
---
 pkgs/games/oh-my-git/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
index 4e17fdb6cf10..e1147d1b48c1 100644
--- a/pkgs/games/oh-my-git/default.nix
+++ b/pkgs/games/oh-my-git/default.nix
@@ -20,7 +20,7 @@
 , libglvnd
 , libpulseaudio
 , zlib
-, libudev
+, udev
 }:
 
 stdenv.mkDerivation rec {
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libglvnd
     libpulseaudio
     zlib
-    libudev
+    udev
   ];
 
   desktopItems = [
