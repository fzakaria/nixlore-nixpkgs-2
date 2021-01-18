From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Mon, 18 Jan 2021 19:36:45 +0000
Message-ID: <109815.patch.ea5a74f794d9@nixpkgs.nixlore.dev>
In-Reply-To: <109815@nixpkgs.nixlore.dev>
References: <109815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109815/commits/ea5a74f794d982410210dbf3b59eaad15872df4e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index dcd63ab9af1d..9a776a9255f8 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -4,6 +4,7 @@ let
   inherit (pkgs.lib) listToAttrs optionalString recurseIntoAttrs mapAttrs filterAttrs;
 
   # These are attributes in compiler and packages that don't support integer-simple.
+  # TODO remove when packages is refactor like compiler
   integerSimpleExcludes = [
     "ghc822Binary"
     "ghc865Binary"
@@ -16,6 +17,7 @@ let
     "ghcHEAD"
   ];
 
+  # TODO remove when packages is refactor like compiler
   nativeBignumIncludes = [
     "ghcHEAD"
   ];
