From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] electron_12: remove
Date: Fri, 18 Nov 2022 13:38:35 +0000
Message-ID: <201768.patch.f33c8b9f8545@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768/commits/f33c8b9f8545e2e963f993d26582ff1d6965e9b4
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
index 0c177c66db2b..aee497d87854 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -25,16 +25,6 @@ rec {
 
   electron = electron_21;
 
-  electron_12 = mkElectron "12.2.3" {
-    armv7l-linux = "4de83c34987ac7b3b2d0c8c84f27f9a34d9ea2764ae1e54fb609a95064e7e71a";
-    aarch64-linux = "d29d234c09ba810d89ed1fba9e405b6975916ea208d001348379f89b50d1835c";
-    x86_64-linux = "deae6d0941762147716b8298476080d961df2a32d0f6f57b244cbe3a2553cd24";
-    i686-linux = "11b4f159cd3b89d916cc05b5231c2cde53f0c6fb5be8e881824fde00daa5e8c2";
-    x86_64-darwin = "5af34f1198ce9fd17e9fa581f57a8ad2c9333187fb617fe943f30b8cde9e6231";
-    aarch64-darwin = "0db2c021a047a4cd5b28eea16490e16bc82592e3f8a4b96fbdc72a292ce13f50";
-    headers = "1idam1xirxqxqg4g7n33kdx2skk0r351m00g59a8yx9z82g06ah9";
-  };
-
   electron_13 = mkElectron "13.6.9" {
     armv7l-linux = "e70cf80ac17850f3291c19a89235c59a7a6e0c791e7965805872ce584479c419";
     aarch64-linux = "cb570f77e46403a75b99740c41b297154f057dc3b9aa75fd235dccc5619972cf";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 48a93fabd812..006f76899ce7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -396,6 +396,7 @@ mapAliases ({
   electron_9 = throw "electron_9 has been removed in favor of newer versions"; # added 2022-11-18
   electron_10 = throw "electron_10 has been removed in favor of newer versions"; # added 2022-11-18
   electron_11 = throw "electron_11 has been removed in favor of newer versions"; # added 2022-11-18
+  electron_12 = throw "electron_12 has been removed in favor of newer versions"; # added 2022-11-18
 
   electrum-dash = throw "electrum-dash has been removed from nixpkgs as the project is abandoned"; # Added 2022-01-01
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69e8bb9fe2c0..12dd787e0895 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16317,7 +16317,6 @@ with pkgs;
 
   inherit (callPackages ../development/tools/electron { })
     electron
-    electron_12
     electron_13
     electron_14
     electron_15
