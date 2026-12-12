From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove Technical27
Date: Sat, 12 Dec 2026 19:06:31 +0000
Message-ID: <601482.patch.7a9950d8628e@nixpkgs.nixlore.dev>
In-Reply-To: <601482@nixpkgs.nixlore.dev>
References: <601482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601482/commits/7a9950d8628ed8d2541c1ffeae45816e23195987
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive.

(cherry picked from commit 7521e98b22dd63bc418130e807cfaa4c426dcb8d)
---
 maintainers/maintainer-list.nix          | 5 -----
 pkgs/by-name/fc/fcitx5-m17n/package.nix  | 4 +++-
 pkgs/by-name/lu/lunar-client/package.nix | 1 -
 3 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a6235f7837ac..8714f7b28009 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27313,11 +27313,6 @@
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
index 576ca57ebcd7..1a912870206d 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -44,7 +44,9 @@ stdenv.mkDerivation rec {
     description = "m17n support for Fcitx5";
     homepage = "https://github.com/fcitx/fcitx5-m17n";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Technical27 ];
+    maintainers = with lib.maintainers; [
+      Holiu618
+    ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 5f1e1757f80b..106ac0223e65 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -37,7 +37,6 @@ appimageTools.wrapType2 rec {
     license = with lib.licenses; [ unfree ];
     mainProgram = "lunarclient";
     maintainers = with lib.maintainers; [
-      Technical27
       surfaceflinger
     ];
     platforms = [ "x86_64-linux" ];
