From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] haskellPackages: revert manual description edits
Date: Sat, 29 Apr 2023 18:49:55 +0000
Message-ID: <228965.patch.79cb171fd5fa@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965/commits/79cb171fd5fa5e23975f39ba1830334d5380c9d0
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commits

- 004c3f3c59fddbfc967ee93ba9adb7792553aa3d
- 82faf2f00644bae4582cb87b6a54289aad87253d
- 5b0b5c8d3a22060111b3c632630164a54e3cc077
- c1356da2df99fba319a5e9c060c5042b35b3f006
- 1f7f2e8907cab5886f5febcda999ccb12f0c9eac

Reason for revert: The descriptions are generated automatically and
would just be reverted on subsequent regenerations of
`hackage-packages.nix`. Such a regeneration is done in this commit to
clean up the diff of further regenerations.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e91b342ff6a8..adc4d362edee 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -17416,7 +17416,7 @@ self: {
        version = "0.0.5";
        sha256 = "0p46b105lixbxqjz8pwxf4asl4s7zdh2ss3nvgmp1rclqfg6cwrq";
        libraryHaskellDepends = [ base ];
-       description = "Pure haskell Red-Black-Tree implementation";
+       description = "Pure haskell Red-Black-Tree implemetation";
        license = lib.licenses.bsd3;
      }) {};
 
@@ -76626,7 +76626,7 @@ self: {
        version = "1.0";
        sha256 = "01gv16yz5y3wyc370a2snihz95wdnl7sk1jz9k7aypixsaw28a2f";
        libraryHaskellDepends = [ base lens typelevel ];
-       description = "Recursive tuple data structure. It is very useful when implementing some lo-level operations, allowing to traverse different elements using Haskell's type classes.";
+       description = "Recursive tuple data structure. It is very usefull when implementing some lo-level operations, allowing to traverse different elements using Haskell's type classes.";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -77818,7 +77818,7 @@ self: {
          base bytestring cereal containers criterion QuickCheck
          quickcheck-instances
        ];
-       description = "This package is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package.";
+       description = "This packge is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package.";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        broken = true;
@@ -131982,7 +131982,7 @@ self: {
        executableHaskellDepends = [
          base containers lens linear mtl random sdl2 sdl2-ttf text vector
        ];
-       description = "Snake game implementation in Haskell using SDL2";
+       description = "Snake game implemetation in Haskell using SDL2";
        license = lib.licenses.gpl3Only;
        badPlatforms = lib.platforms.darwin;
        hydraPlatforms = lib.platforms.none;
@@ -289504,7 +289504,7 @@ self: {
          base bytestring cabal-test-bin hspec hspec-test-sandbox process
          shakespeare test-sandbox text unix
        ];
-       description = "Lightweight development environments using test-sandbox";
+       description = "Lightweight development enviroments using test-sandbox";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "test-sandbox-compose";
