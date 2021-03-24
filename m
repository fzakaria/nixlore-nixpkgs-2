From: "Luke Clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.json-directory is not broken
Date: Wed, 24 Mar 2021 03:26:22 +0000
Message-ID: <117440.patch.3549a15b0b20@nixpkgs.nixlore.dev>
In-Reply-To: <117440@nixpkgs.nixlore.dev>
References: <117440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117440/commits/3549a15b0b20a28607c5ae1cef15e465e0aebf2e
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 08fb8aa88f75..3f2154143652 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -7291,7 +7291,6 @@ broken-packages:
   - json-builder
   - JSON-Combinator
   - JSON-Combinator-Examples
-  - json-directory
   - json-encoder
   - json-enumerator
   - json-extra
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 345632ddd8b4..29d1af3b38e8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -152411,7 +152411,6 @@ self: {
        description = "Load JSON from files in a directory structure";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "json-encoder" = callPackage
