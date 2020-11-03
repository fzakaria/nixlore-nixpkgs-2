From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.shellFor: fix spelling and grammar mistakes
Date: Tue, 03 Nov 2020 07:52:46 +0000
Message-ID: <102598.patch.564311c701c7@nixpkgs.nixlore.dev>
In-Reply-To: <102598@nixpkgs.nixlore.dev>
References: <102598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102598/commits/564311c701c7087c3372b1b75678fd589d7b42cc
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: maralorn <malte.brandy@maralorn.de>
---
 pkgs/development/haskell-modules/make-package-set.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index c5604aa41962..6994dcf5e540 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -290,19 +290,18 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
       { # Packages to create this development shell for.  These are usually
         # your local packages.
         packages
-      , # Whether or not to generated a Hoogle database for all the
+      , # Whether or not to generate a Hoogle database for all the
         # dependencies.
         withHoogle ? false
       , ...
       } @ args:
       let
         # A list of the packages we want to build a development shell for.
-        #
         # This is a list of Haskell package derivations.
         selected = packages self;
 
-        # This is a list of attribute sets, where the each attribute set
-        # corresponds to the build inputs one of the packages input to shellFor.
+        # This is a list of attribute sets, where each attribute set
+        # corresponds to the build inputs of one of the packages input to shellFor.
         #
         # Each attribute has keys like buildDepends, executableHaskellDepends,
         # testPkgconfigDepends, etc.  The values for the keys of the attribute
