From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] haskell.packages: Show minor version in test names
Date: Sun, 18 Sep 2022 11:54:44 +0000
Message-ID: <191788.patch.b6f1e6a1b261@nixpkgs.nixlore.dev>
In-Reply-To: <191788@nixpkgs.nixlore.dev>
References: <191788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191788/commits/b6f1e6a1b26174624e1ef9127710b4d96a74ee53
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d0819557d6cb..e9be5e269b85 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -49,10 +49,10 @@ let
 
   # list of all compilers to test specific packages on
   released = with compilerNames; [
-    ghc88
-    ghc810
-    ghc90
-    ghc92
+    ghc884
+    ghc8107
+    ghc902
+    ghc924
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
