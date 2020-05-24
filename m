From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lumina.lumina: desktop-file-utils is not needed
Date: Sun, 24 May 2020 16:46:50 +0000
Message-ID: <88791.patch.ae59996dd97c@nixpkgs.nixlore.dev>
In-Reply-To: <88791@nixpkgs.nixlore.dev>
References: <88791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88791/commits/ae59996dd97c84e8d401e4db477ac054444259d2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lumina/lumina/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index af79cb896360..9ba8da82e535 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, desktop-file-utils
 , fluxbox
 , numlockx
 , qmake
@@ -33,7 +32,6 @@ mkDerivation rec {
   ];
 
   buildInputs = [
-    desktop-file-utils
     fluxbox # window manager for Lumina DE
     numlockx # required for changing state of numlock at login
     qtbase
