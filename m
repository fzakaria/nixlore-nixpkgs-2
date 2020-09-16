From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corefonts: fix hash mismatch update
Date: Wed, 16 Sep 2020 19:18:18 +0000
Message-ID: <98122.patch.b529c6cf6528@nixpkgs.nixlore.dev>
In-Reply-To: <98122@nixpkgs.nixlore.dev>
References: <98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98122/commits/b529c6cf652860c3cda0c5e29d6233ea0d0a1e17
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/corefonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
index e4107cd4b998..ed28f6b5e6ce 100644
--- a/pkgs/data/fonts/corefonts/default.nix
+++ b/pkgs/data/fonts/corefonts/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "0baadsrgpqj15fgjmcn0aim0k0nk7mvivcxinw1zwg61kkcwhalx";
+  outputHash = "089d2m9bvaacj36qdq77pcazji0sbbr796shic3k52cpxkjnzbwh";
 
   meta = with stdenv.lib; {
     homepage = "http://corefonts.sourceforge.net/";
