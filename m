From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wargus: remove unused
Date: Thu, 29 Dec 2022 02:03:58 +0000
Message-ID: <208180.patch.0322654e173c@nixpkgs.nixlore.dev>
In-Reply-To: <208180@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180/commits/0322654e173c3d760f00fd0fd2fcc8ff79b4a5e9
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wargus/default.nix   | 2 +-
 pkgs/games/wargus/stratagus.nix | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
index 47e6d583aece..fbe05e37a9cc 100644
--- a/pkgs/games/wargus/default.nix
+++ b/pkgs/games/wargus/default.nix
@@ -2,7 +2,7 @@
 , requireFile, runCommand, p7zip
 , cmake, pkg-config, makeWrapper
 , zlib, bzip2, libpng
-, dialog, python3, cdparanoia, ffmpeg
+, ffmpeg
 }:
 
 let
diff --git a/pkgs/games/wargus/stratagus.nix b/pkgs/games/wargus/stratagus.nix
index fc4f23427994..754a3f0fbfbc 100644
--- a/pkgs/games/wargus/stratagus.nix
+++ b/pkgs/games/wargus/stratagus.nix
@@ -1,6 +1,5 @@
 { lib, stdenv, fetchFromGitHub
-, cmake, pkg-config, makeWrapper
-, zlib, bzip2, libpng, lua5_1, toluapp
+, cmake, pkg-config, zlib, bzip2, libpng, lua5_1, toluapp
 , SDL2, SDL2_mixer, SDL2_image, libGL
 }:
 
