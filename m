From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/38] release-haskell.nix: test weeder for currently working GHC versions
Date: Sun, 29 May 2022 17:14:44 +0000
Message-ID: <175328.patch.6e267b064bd2@nixpkgs.nixlore.dev>
In-Reply-To: <175328@nixpkgs.nixlore.dev>
References: <175328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175328/commits/6e267b064bd2437050c9800ddc07465875cd8752
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 0c5ac7d7514c..8de8d2fb3f4a 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -376,6 +376,11 @@ let
       spectacle = [
         compilerNames.ghc8107
       ];
+      weeder = [
+        compilerNames.ghc8107
+        compilerNames.ghc902
+        compilerNames.ghc923
+      ];
     })
     {
       mergeable = pkgs.releaseTools.aggregate {
