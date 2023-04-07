From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] haskell-language-server: Enabe builds for ghc 9.6.1
Date: Fri, 07 Apr 2023 22:13:05 +0000
Message-ID: <225231.patch.ec0692709560@nixpkgs.nixlore.dev>
In-Reply-To: <225231@nixpkgs.nixlore.dev>
References: <225231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225231/commits/ec069270956013e45d4b627391e21c3c81dce4b4
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 030739893bb5..893f7134e26a 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -497,8 +497,6 @@ let
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 1.9.0.0
         compilerNames.ghc884
-        # https://github.com/haskell/haskell-language-server/issues/3502
-        compilerNames.ghc961
       ] released;
       hoogle = lib.subtractLists [
         compilerNames.ghc961
