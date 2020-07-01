From: "Siva Mahadevan" <me@svmhdvn.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc810x: remove obsolete overrides (4/x)
Date: Wed, 01 Jul 2020 15:41:47 +0000
Message-ID: <91951.patch.ac690a78741e@nixpkgs.nixlore.dev>
In-Reply-To: <91951@nixpkgs.nixlore.dev>
References: <91951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91951/commits/ac690a78741eb84d024562c9d61206bc85e13e6e
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tasty-expected-failure: -doJailbreak
tasty-rerun: -doJailbreak
vector: -doJailbreak
zlib: -doJailbreak
aeson-diff: -doJailbreak
---
 .../development/haskell-modules/configuration-ghc-8.10.x.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 98e814b79d7d..3662ddc7617c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -78,11 +78,7 @@ self: super: {
   split = doJailbreak super.split;
   system-fileio = doJailbreak super.system-fileio;
   tar = doJailbreak super.tar;
-  tasty-expected-failure = doJailbreak super.tasty-expected-failure;
-  tasty-rerun = doJailbreak super.tasty-rerun;  # https://github.com/ocharles/tasty-rerun/issues/18
   unliftio-core = doJailbreak super.unliftio-core;
-  vector = doJailbreak super.vector;
-  zlib = doJailbreak super.zlib;
 
   # Use the latest version to fix the build.
   lens = self.lens_4_19_2;
@@ -99,7 +95,6 @@ self: super: {
   ghc-lib-parser-ex = super.ghc-lib-parser-ex.override { ghc-lib-parser = null; };
 
   # Jailbreak to fix the build.
-  aeson-diff = doJailbreak super.aeson-diff;
   brick = doJailbreak super.brick;
   cabal-plan = doJailbreak super.cabal-plan;
   cborg = doJailbreak super.cborg;
