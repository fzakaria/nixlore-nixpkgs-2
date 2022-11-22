From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.{pandoc,hlegder}: adopt maintainership from peti
Date: Tue, 22 Nov 2022 18:43:13 +0000
Message-ID: <202386.patch.5ea27e75fdd7@nixpkgs.nixlore.dev>
In-Reply-To: <202386@nixpkgs.nixlore.dev>
References: <202386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202386/commits/5ea27e75fdd7a5e812d9a8a7483eb317227c81c8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ++--
 pkgs/development/haskell-modules/hackage-packages.nix         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 04814ecc53eb..72cde9bc48ca 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -335,7 +335,6 @@ package-maintainers:
     - cabal2spec
     - funcmp
     - git-annex
-    - hledger
     - hledger-interest
     - hledger-ui
     - hledger-web
@@ -345,7 +344,6 @@ package-maintainers:
     - hsyslog
     - logging-facade-syslog
     - nix-paths
-    - pandoc
     - structured-haskell-mode
     - titlecase
     - xmonad
@@ -404,6 +402,8 @@ package-maintainers:
     - gopher-proxy
     # other packages I can help out for
     - cabal-install
+    - hledger
+    - pandoc
     - systemd
     - fast-logger
     - flat
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 676ab442bd77..2c962e05c311 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -138899,7 +138899,7 @@ self: {
        description = "Command-line interface for the hledger accounting system";
        license = lib.licenses.gpl3Only;
        mainProgram = "hledger";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "hledger-api" = callPackage
@@ -209763,7 +209763,7 @@ self: {
        description = "Conversion between markup formats";
        license = lib.licenses.gpl2Plus;
        mainProgram = "pandoc";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.sternenseemann ];
      }) {};
 
   "pandoc-citeproc" = callPackage
