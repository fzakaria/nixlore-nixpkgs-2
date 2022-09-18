From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] haskell.compiler.native-bignum: Readd missing minor versions
Date: Sun, 18 Sep 2022 11:54:47 +0000
Message-ID: <191788.patch.413c67c96d38@nixpkgs.nixlore.dev>
In-Reply-To: <191788@nixpkgs.nixlore.dev>
References: <191788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191788/commits/413c67c96d3802941d3d1443813df9b7fad170b8
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index bad2ae124338..66e94b12c5b0 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -25,8 +25,11 @@ let
 
   nativeBignumIncludes = [
     "ghc90"
+    "ghc902"
     "ghc92"
+    "ghc924"
     "ghc94"
+    "ghc942"
     "ghcHEAD"
   ];
 
