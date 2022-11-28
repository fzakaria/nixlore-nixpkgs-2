From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/90] haskellPackages.{pandoc,hlegder}: adopt maintainership from peti
Date: Mon, 28 Nov 2022 19:49:49 +0000
Message-ID: <203499.patch.c34ff3021c07@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/c34ff3021c07a627e2c23ea7832ed40825195084
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ++--
 pkgs/development/haskell-modules/hackage-packages.nix         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 5a4cb8bdd968..35145003d8ae 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -337,7 +337,6 @@ package-maintainers:
     - cabal2spec
     - funcmp
     - git-annex
-    - hledger
     - hledger-interest
     - hledger-ui
     - hledger-web
@@ -347,7 +346,6 @@ package-maintainers:
     - hsyslog
     - logging-facade-syslog
     - nix-paths
-    - pandoc
     - structured-haskell-mode
     - titlecase
     - xmonad
@@ -406,6 +404,8 @@ package-maintainers:
     - gopher-proxy
     # other packages I can help out for
     - cabal-install
+    - hledger
+    - pandoc
     - systemd
     - fast-logger
     - flat
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6abcdb9354da..8dce37f8c569 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -138845,7 +138845,7 @@ self: {
        description = "Command-line interface for the hledger accounting system";
        license = lib.licenses.gpl3Only;
        mainProgram = "hledger";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "hledger-api" = callPackage
@@ -209693,7 +209693,7 @@ self: {
        description = "Conversion between markup formats";
        license = lib.licenses.gpl2Plus;
        mainProgram = "pandoc";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "pandoc-citeproc" = callPackage
