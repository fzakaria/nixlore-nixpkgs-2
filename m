From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postscript-lexmark: remove phases
Date: Mon, 02 Aug 2021 19:21:39 +0000
Message-ID: <132446.patch.c07e7d877b6a@nixpkgs.nixlore.dev>
In-Reply-To: <132446@nixpkgs.nixlore.dev>
References: <132446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132446/commits/c07e7d877b6adfbaef07946b9719ea6e30a86293
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/postscript-lexmark/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/misc/drivers/postscript-lexmark/default.nix b/pkgs/misc/drivers/postscript-lexmark/default.nix
index ebc6439dd5ca..64a38239a9b0 100644
--- a/pkgs/misc/drivers/postscript-lexmark/default.nix
+++ b/pkgs/misc/drivers/postscript-lexmark/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ rpmextract ];
 
-  phases = [ "unpackPhase" "installPhase"];
-
   sourceRoot = ".";
 
   unpackPhase = ''
