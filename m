From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ksnip: Remove deleted packages from `all-packages`
Date: Wed, 15 Sep 2021 21:52:19 +0000
Message-ID: <138064.patch.5e39a98d15d0@nixpkgs.nixlore.dev>
In-Reply-To: <138064@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064/commits/5e39a98d15d03326b260a0429936494bb9eb3237
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dab46d839969..5e6c743d3091 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16466,10 +16466,6 @@ with pkgs;
 
   judy = callPackage ../development/libraries/judy { };
 
-  kColorPicker = libsForQt5.callPackage ../development/libraries/kColorPicker { };
-
-  kImageAnnotator = libsForQt5.callPackage ../development/libraries/kImageAnnotator { };
-
   kddockwidgets = libsForQt5.callPackage ../development/libraries/kddockwidgets { };
 
   keybinder = callPackage ../development/libraries/keybinder {
