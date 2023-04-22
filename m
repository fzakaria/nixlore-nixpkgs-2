From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] schemes: remove blueprint-compiler dep
Date: Sat, 22 Apr 2023 23:33:42 +0000
Message-ID: <227706.patch.3388c4264ba5@nixpkgs.nixlore.dev>
In-Reply-To: <227706@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706/commits/3388c4264ba5fa6d2d01173e6f8d643b21eb3d5b
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/schemes/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
index 5abcb7865002..ee0bc0a4af30 100644
--- a/pkgs/applications/misc/schemes/default.nix
+++ b/pkgs/applications/misc/schemes/default.nix
@@ -9,7 +9,6 @@
 , libgee
 , libadwaita
 , gtksourceview5
-, blueprint-compiler
 , wrapGAppsHook4
 , appstream-glib
 , desktop-file-utils
@@ -37,7 +36,6 @@ stdenv.mkDerivation rec {
     wrapGAppsHook4
     appstream-glib
     desktop-file-utils
-    blueprint-compiler
   ];
 
   buildInputs = [
