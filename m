From: "Legion Orsetti" <avis@queereen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.4.6 -> 1.4.7
Date: Mon, 18 Sep 2023 04:32:54 +0000
Message-ID: <255805.patch.3373985b2369@nixpkgs.nixlore.dev>
In-Reply-To: <255805@nixpkgs.nixlore.dev>
References: <255805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255805/commits/3373985b2369f6a5e11f415aee7960ee1e99aaae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6ae95f74b9e4e7e9a4c186971d299ea37ded41c)
---
 pkgs/misc/vencord/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
index 4d2c9449bfa9..4319007fd2fa 100644
--- a/pkgs/misc/vencord/default.nix
+++ b/pkgs/misc/vencord/default.nix
@@ -6,8 +6,8 @@
 , buildWebExtension ? false
 }:
 let
-  version = "1.4.6";
-  gitHash = "9b987d1";
+  version = "1.4.7";
+  gitHash = "25a1d93";
 in
 buildNpmPackage rec {
   pname = "vencord";
@@ -17,7 +17,7 @@ buildNpmPackage rec {
     owner = "Vendicated";
     repo = "Vencord";
     rev = "v${version}";
-    sha256 = "sha256-LVFCf2BdTdl4t+Fp2oM7jAskzGx/fhSr6tNcaZ1X8xA=";
+    sha256 = "sha256-bSLPZJyBKws+6IE4YTgQTMau5yKpHJdq5tw6Jg1Uc/s=";
   };
 
   ESBUILD_BINARY_PATH = lib.getExe (esbuild.override {
