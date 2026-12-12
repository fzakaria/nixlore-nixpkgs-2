From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove Technical27
Date: Sat, 12 Dec 2026 19:02:54 +0000
Message-ID: <601478.patch.18d5b55b6660@nixpkgs.nixlore.dev>
In-Reply-To: <601478@nixpkgs.nixlore.dev>
References: <601478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601478/commits/18d5b55b666035436ebd9bf425e05add00a931d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive.

(cherry picked from commit 7521e98b22dd63bc418130e807cfaa4c426dcb8d)
---
 maintainers/maintainer-list.nix          | 5 -----
 pkgs/by-name/fc/fcitx5-m17n/package.nix  | 1 -
 pkgs/by-name/lu/lunar-client/package.nix | 1 -
 3 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08850f2b6be5..e4da5ed23a6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29432,11 +29432,6 @@
     githubId = 164197;
     name = "techknowlogick";
   };
-  Technical27 = {
-    github = "Technical27";
-    githubId = 38222826;
-    name = "Aamaruvi Yogamani";
-  };
   technobaboo = {
     github = "technobaboo";
     githubId = 4541968;
diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
index ea1f36e4b98e..a822d406f097 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fcitx/fcitx5-m17n";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      Technical27
       Holiu618
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index af676f28e0cc..e5a84ee9556f 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -33,7 +33,6 @@ appimageTools.wrapType2 (finalAttrs: {
     license = lib.licenses.unfree;
     mainProgram = "lunarclient";
     maintainers = with lib.maintainers; [
-      Technical27
       surfaceflinger
     ];
     platforms = [ "x86_64-linux" ];
