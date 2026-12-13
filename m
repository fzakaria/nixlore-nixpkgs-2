From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo5: 0.13.1 -> 0.14.0
Date: Sun, 13 Dec 2026 20:20:13 +0000
Message-ID: <601997.patch.5d8ede6f7098@nixpkgs.nixlore.dev>
In-Reply-To: <601997@nixpkgs.nixlore.dev>
References: <601997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601997/commits/5d8ede6f7098b43223ee88dc6b790f9a3bae0a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solo5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index b229ee6dbcdf..e39e6c27e3c7 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "0.13.1";
+  version = "0.14.0";
   # list of all theoretically available targets
   targets = [
     "genode"
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/Solo5/solo5/releases/download/v${version}/solo5-v${version}.tar.gz";
-    hash = "sha256-Fbu2XnLb6yBmiMJD5eqejlVpi68yvMRggYrhXtDdQ0Y=";
+    hash = "sha256-MXZnfmmuoi7uw+wiMW463LNxyMgJzKwOp48951IytWI=";
   };
 
   configurePhase = ''
