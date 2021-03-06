From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] Update pkgs/development/haskell-modules/configuration-common.nix
Date: Sat, 06 Mar 2021 14:36:42 +0000
Message-ID: <115256.patch.b5628fc7ad69@nixpkgs.nixlore.dev>
In-Reply-To: <115256@nixpkgs.nixlore.dev>
References: <115256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115256/commits/b5628fc7ad6951ca7201fb44d02246d6a4f7a972
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b69ced6e127a..142892810257 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1621,8 +1621,7 @@ self: super: {
   amazonka = appendPatches (doJailbreak super.amazonka) [
     (pkgs.fetchpatch {
       stripLen = 1;
-      url =
-        "https://github.com/brendanhay/amazonka/commit/43ddd87b1ebd6af755b166e16336259ec025b337.patch";
+      url = "https://github.com/brendanhay/amazonka/commit/43ddd87b1ebd6af755b166e16336259ec025b337.patch";
       sha256 = "1x9l5xgvrh908di6whpavyp08cys11v3yn6rc21zw87xiyigdbi3";
     })
   ];
