From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] haskellPackages: Sort and extend my maintainership
Date: Sun, 20 Nov 2022 08:35:24 +0000
Message-ID: <202022.patch.686cd3ec03b0@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/686cd3ec03b0c2ada195e7bb13aa6c459c75ae40
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml             | 13 +++++++++----
 .../haskell-modules/hackage-packages.nix            |  5 +++++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index f669649a92cf..48efce490360 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -426,17 +426,22 @@ package-maintainers:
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
