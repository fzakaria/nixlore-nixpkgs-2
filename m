From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] electron_15: remove
Date: Fri, 18 Nov 2022 13:38:43 +0000
Message-ID: <201768.patch.ae205835c6a6@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768/commits/ae205835c6a69a6756e99b74e5f662d0142cfe90
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/default.nix | 10 ----------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index 836fe35c1ce3..82eb3a73c4c1 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -25,16 +25,6 @@ rec {
 
   electron = electron_21;
 
-  electron_15 = mkElectron "15.5.2" {
-    armv7l-linux = "da434095fd7cc17d85ebca5eab3510ec7ff73ace4edc933fe2f27a716ca711c0";
-    aarch64-linux = "bcec3f962c7acefc8690680a19df9d83721db7e5db55c7b7a8946365139457a6";
-    x86_64-linux = "a4a95888c313dbe279f5f9d9dfd99f56a2a1b6b905fb6cba3b284322fe19a530";
-    i686-linux = "0fd1dd9027bfdbc573fd39e163b6b3f8c07e8ac1586a554e65e7324e7fa7ea35";
-    x86_64-darwin = "688cc1d501d32afa5efe1883be42446b61f404d4a5e84bd9815254b5437c869b";
-    aarch64-darwin = "b43237d7612ada2f2dccaf6e13fa70ba938dc48f1e2f895558949dd372171db7";
-    headers = "0jbxazkjkm8g8b8d0ini2l4q9z7885mz5vyj74lf85lqdfqzgzc0";
-  };
-
   electron_16 = mkElectron "16.2.3" {
     armv7l-linux = "9b442b17349dcec08e6efadecf9d338a7f4b2955635fed2a78374af850ceee5d";
     aarch64-linux = "eec581d162b494a7bcba4b0221f3beac9f359b48fb8612c83ce6ad7ac63094cd";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 46f701eee509..6c3f3bf1bb07 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -400,6 +400,7 @@ mapAliases ({
   electron_12 = throw "electron_12 has been removed in favor of newer versions"; # added 2022-11-18
   electron_13 = throw "electron_13 has been removed in favor of newer versions"; # added 2022-11-18
   electron_14 = throw "electron_14 has been removed in favor of newer versions"; # added 2022-11-18
+  electron_15 = throw "electron_15 has been removed in favor of newer versions"; # added 2022-11-18
 
   electrum-dash = throw "electrum-dash has been removed from nixpkgs as the project is abandoned"; # Added 2022-01-01
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d05b27a8183..d10b85ac7450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16309,7 +16309,6 @@ with pkgs;
 
   inherit (callPackages ../development/tools/electron { })
     electron
-    electron_15
     electron_16
     electron_17
     electron_18
