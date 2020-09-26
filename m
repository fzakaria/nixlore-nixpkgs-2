From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghc8102Binary: add to integerSimpleExcludes
Date: Sat, 26 Sep 2020 12:38:03 +0000
Message-ID: <98859.patch.2fb1327dcc89@nixpkgs.nixlore.dev>
In-Reply-To: <98859@nixpkgs.nixlore.dev>
References: <98859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98859/commits/2fb1327dcc8987159c21ad40ce1f1c8cb19265af
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 7a4ed9755188..b21a3040c042 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -5,6 +5,7 @@ let
   integerSimpleExcludes = [
     "ghc822Binary"
     "ghc865Binary"
+    "ghc8102Binary"
     "ghcjs"
     "ghcjs86"
     "integer-simple"
