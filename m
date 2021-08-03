From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare: 1.12rc2 -> 1.12
Date: Tue, 03 Aug 2021 07:58:23 +0000
Message-ID: <132512.patch.b38d8b99609c@nixpkgs.nixlore.dev>
In-Reply-To: <132512@nixpkgs.nixlore.dev>
References: <132512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132512/commits/b38d8b99609ceb0363136c05e9115db758172f0d
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/flare/default.nix | 2 +-
 pkgs/games/flare/engine.nix  | 4 ++--
 pkgs/games/flare/game.nix    | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/flare/default.nix b/pkgs/games/flare/default.nix
index 8cd70aed6143..9b4b6848aea0 100644
--- a/pkgs/games/flare/default.nix
+++ b/pkgs/games/flare/default.nix
@@ -1,7 +1,7 @@
 { lib, buildEnv, callPackage, makeWrapper, Cocoa }:
 
 buildEnv {
-  name = "flare-1.12rc2";
+  name = "flare-1.12";
 
   paths = [
     (callPackage ./engine.nix { inherit Cocoa; })
diff --git a/pkgs/games/flare/engine.nix b/pkgs/games/flare/engine.nix
index 1f1f35a3762d..fc7415ba3ec3 100644
--- a/pkgs/games/flare/engine.nix
+++ b/pkgs/games/flare/engine.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flare-engine";
-  version = "1.12rc2";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "flareteam";
     repo = pname;
     rev = "v${version}";
-    sha256 = "10il9dpbcka1w5glmhv48bqwww44csmhq426lvsc7z84444gvvgq";
+    sha256 = "0swav6fzz970wj4iic3b7y06haa05720s2wivc8w7wcw9nzcac7j";
   };
 
   patches = [ ./desktop.patch ];
diff --git a/pkgs/games/flare/game.nix b/pkgs/games/flare/game.nix
index 10e27b4d39c0..9903f0b58204 100644
--- a/pkgs/games/flare/game.nix
+++ b/pkgs/games/flare/game.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flare-game";
-  version = "1.12rc2";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "flareteam";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0k9fnbaqfgmih8bd0sh3kbk6f6v74i95wrbkij48gp48pq8yqbf9";
+    sha256 = "15k9r7w587pvkzrln0670hhq5fzif8k7xmrhb0nl3z3fi6dw3mmc";
   };
 
   nativeBuildInputs = [ cmake ];
