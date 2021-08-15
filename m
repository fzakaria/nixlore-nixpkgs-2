From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-git: Add libudev
Date: Sun, 15 Aug 2021 23:38:00 +0000
Message-ID: <134275.patch.a13f8aa9be14@nixpkgs.nixlore.dev>
In-Reply-To: <134275@nixpkgs.nixlore.dev>
References: <134275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134275/commits/a13f8aa9be146c91c244e25580dd9b6ee369756f
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/oh-my-git/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
index 542effa65965..4e17fdb6cf10 100644
--- a/pkgs/games/oh-my-git/default.nix
+++ b/pkgs/games/oh-my-git/default.nix
@@ -20,6 +20,7 @@
 , libglvnd
 , libpulseaudio
 , zlib
+, libudev
 }:
 
 stdenv.mkDerivation rec {
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     libglvnd
     libpulseaudio
     zlib
+    libudev
   ];
 
   desktopItems = [
