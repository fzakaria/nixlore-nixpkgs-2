From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] haskellPackages: adopt maintainership of core haskell infra pkgs
Date: Sun, 20 Nov 2022 08:35:48 +0000
Message-ID: <202022.patch.574eaa26375f@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/574eaa26375f9b6bdd1956fd2cfc9318e9c72675
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

peti is no longer active and I am working on these packages anyways /
am upstream maintainer anyways.
---
 .../configuration-hackage2nix/main.yaml              | 12 ++++++------
 .../development/haskell-modules/hackage-packages.nix | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index e5f93ef4d17b..1119f5e94085 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -329,13 +329,9 @@ package-maintainers:
   pacien:
     - ldgallery-compiler
   peti:
-    - cabal-install
-    - cabal2nix
     - cabal2spec
-    - distribution-nixpkgs
     - funcmp
     - git-annex
-    - hackage-db
     - hledger
     - hledger-interest
     - hledger-ui
@@ -344,8 +340,6 @@ package-maintainers:
     - hsdns
     - hsemail
     - hsyslog
-    - jailbreak-cabal
-    - language-nix
     - logging-facade-syslog
     - nix-paths
     - pandoc
@@ -398,9 +392,15 @@ package-maintainers:
     - zre
   sternenseemann:
     # also maintain upstream package
+    - cabal2nix
+    - distribution-nixpkgs
+    - hackage-db
+    - language-nix
+    - jailbreak-cabal
     - spacecookie
     - gopher-proxy
     # other packages I can help out for
+    - cabal-install
     - systemd
     - fast-logger
     - flat
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1ed024848de6..6abcdb9354da 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -51885,7 +51885,7 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "cabal";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
        broken = true;
      }) {Cabal-QuickCheck = null; Cabal-described = null; 
          Cabal-tree-diff = null;};
@@ -52577,7 +52577,7 @@ self: {
        '';
        description = "Convert Cabal files into Nix build instructions";
        license = lib.licenses.bsd3;
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "cabal2spec" = callPackage
@@ -82537,7 +82537,7 @@ self: {
        ];
        description = "Types and functions to manipulate the Nixpkgs distribution";
        license = lib.licenses.bsd3;
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "distribution-opensuse" = callPackage
@@ -122049,7 +122049,7 @@ self: {
        ];
        description = "Access cabal-install's Hackage database via Data.Map";
        license = lib.licenses.bsd3;
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "hackage-diff" = callPackage
@@ -162909,7 +162909,7 @@ self: {
        description = "Strip version restrictions from Cabal files";
        license = lib.licenses.bsd3;
        mainProgram = "jailbreak-cabal";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "jalaali" = callPackage
@@ -171316,7 +171316,7 @@ self: {
        ];
        description = "Data types and functions to represent the Nix language";
        license = lib.licenses.bsd3;
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "language-oberon" = callPackage
