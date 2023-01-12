From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/43] haskellPackages: add raehik as maintainer for own pkgs
Date: Thu, 12 Jan 2023 13:45:04 +0000
Message-ID: <210353.patch.c99c1751cc80@nixpkgs.nixlore.dev>
In-Reply-To: <210353@nixpkgs.nixlore.dev>
References: <210353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210353/commits/c99c1751cc80cc47cc75cfb3eb5ac46b9a4e5d9e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ++++
 pkgs/development/haskell-modules/hackage-packages.nix         | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 52ba243cb0d0..5d19f78c8494 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -357,6 +357,10 @@ package-maintainers:
     - persistent-sqlite
     - persistent-template
     - shakespeare
+  raehik:
+    - strongweak
+    - binrep
+    - bytepatch
   roberth:
     - arion-compose
     - cabal-pkg-config-version-hook
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 62894e222998..e7a943b9b368 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -44366,6 +44366,7 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Encode precise binary representations directly in types";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.raehik ];
      }) {};
 
   "bins" = callPackage
@@ -50635,6 +50636,7 @@ self: {
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "bytepatch";
+       maintainers = [ lib.maintainers.raehik ];
      }) {};
 
   "bytes" = callPackage
@@ -273900,6 +273902,7 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Convert between strong and weak representations of types";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.raehik ];
      }) {};
 
   "strptime" = callPackage
