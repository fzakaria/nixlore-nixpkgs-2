From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/90] haskellPackages: Sort and extend my maintainership
Date: Mon, 28 Nov 2022 19:49:27 +0000
Message-ID: <203499.patch.27ade52c2513@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/27ade52c25139d9d5b9e8f2494b6a0a62013d205
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml             | 13 +++++++++----
 .../haskell-modules/hackage-packages.nix            |  5 +++++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d3c532d3fe49..989b65971266 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -431,17 +431,22 @@ package-maintainers:
   terlar:
     - nix-diff
   turion:
-    - rhine
-    - rhine-gloss
+    - Agda
+    - dunai
     - essence-of-live-coding
     - essence-of-live-coding-gloss
     - essence-of-live-coding-pulse
     - essence-of-live-coding-quickcheck
-    - Agda
-    - dunai
+    - essence-of-live-coding-warp
     - finite-typelits
+    - has-transformers
+    - monad-bayes
+    - monad-schedule
     - pulse-simple
+    - rhine
+    - rhine-gloss
     - simple-affine-space
+    - time-domain
   utdemir:
     - nix-tree
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1d5225413f33..6cfa7b85c737 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -91744,6 +91744,7 @@ self: {
        ];
        description = "General purpose live coding framework";
        license = lib.licenses.bsd3;
+       maintainers = [ lib.maintainers.turion ];
      }) {};
 
   "estimator" = callPackage
@@ -125815,6 +125816,7 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "This library 'Has' transformers";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.turion ];
      }) {};
 
   "hasbolt" = callPackage
@@ -190436,6 +190438,7 @@ self: {
        description = "A library for probabilistic programming";
        license = lib.licenses.mit;
        mainProgram = "example";
+       maintainers = [ lib.maintainers.turion ];
      }) {};
 
   "monad-bool" = callPackage
@@ -191393,6 +191396,7 @@ self: {
        ];
        description = "A new, simple, composable concurrency abstraction";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.turion ];
      }) {};
 
   "monad-skeleton" = callPackage
@@ -282894,6 +282898,7 @@ self: {
        libraryHaskellDepends = [ base time ];
        description = "A library for time domains and durations";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.turion ];
      }) {};
 
   "time-extras" = callPackage
