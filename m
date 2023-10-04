From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/55] release-haskell.nix: fix HLS GHC exclusions
Date: Wed, 04 Oct 2023 20:24:10 +0000
Message-ID: <259060.patch.e63a47bef936@nixpkgs.nixlore.dev>
In-Reply-To: <259060@nixpkgs.nixlore.dev>
References: <259060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259060/commits/e63a47bef93698768a54bc77e5c423975c6759b4
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index e1b950926656..40b1d6aacd93 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -491,9 +491,9 @@ let
       funcmp = released;
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 1.9.0.0
-        compilerNames.ghc88
+        compilerNames.ghc884
         # Support ceased as of 2.3.0.0
-        compilerNames.ghc810
+        compilerNames.ghc8107
       ] released;
       hoogle = lib.subtractLists [
         compilerNames.ghc962
