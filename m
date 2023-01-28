From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/65] haskellPackages.ghcide: Drop maintainership
Date: Sat, 28 Jan 2023 06:29:50 +0000
Message-ID: <213089.patch.3988efd73f74@nixpkgs.nixlore.dev>
In-Reply-To: <213089@nixpkgs.nixlore.dev>
References: <213089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213089/commits/3988efd73f74a4c30d0fac0a926e46ba1b2905ee
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I only care about it as a dependency of haskell-language-server
---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d61ab5200ceb..4980c5205b77 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -296,7 +296,6 @@ package-maintainers:
     - emanote
     - generic-optics
     - ghcid
-    - ghcide
     - haskell-language-server
     - hedgehog
     - hledger
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e105bb568dc8..e075ad8effca 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -111601,7 +111601,6 @@ self: {
        testToolDepends = [ implicit-hie ];
        description = "The core of an IDE";
        license = lib.licenses.asl20;
-       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "ghcide-bench" = callPackage
