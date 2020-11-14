From: "Kai Harries" <kai.harries@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] [20.09] git-mediate: 1.0.8 -> 1.0.8.1
Date: Sat, 14 Nov 2020 09:45:12 +0000
Message-ID: <103788.patch.e5aef9821bf5@nixpkgs.nixlore.dev>
In-Reply-To: <103788@nixpkgs.nixlore.dev>
References: <103788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103788/commits/e5aef9821bf5ab8efa736f526a66de6396cdf25c
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After update to 1.0.8.1 git-mediate is buildable again
---
 .../haskell-modules/configuration-hackage2nix.yaml          | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix       | 6 +++---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index adfa0106921a..0dc527f82430 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5386,7 +5386,6 @@ broken-packages:
   - git-fmt
   - git-gpush
   - git-jump
-  - git-mediate
   - git-monitor
   - git-object
   - git-remote-ipfs
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2447d02901b2..a8d75fd7c800 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -102182,8 +102182,8 @@ self: {
      }:
      mkDerivation {
        pname = "git-mediate";
-       version = "1.0.8";
-       sha256 = "0g81v358vqlfsz5bx8arnzjn0bnjd9k835mn8z0kp4d341z0y8l1";
+       version = "1.0.8.1";
+       sha256 = "0ry437v01vc3d462zgg0jn113l24lcry5lgdv2y0rmyy6wfq8i7f";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
@@ -102193,7 +102193,7 @@ self: {
        description = "Tool to help resolving git conflicts";
        license = stdenv.lib.licenses.gpl2;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
+       broken = false;
      }) {};
 
   "git-monitor" = callPackage
