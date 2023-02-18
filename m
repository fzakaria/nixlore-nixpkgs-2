From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Rename test
Date: Sat, 18 Feb 2023 21:49:44 +0000
Message-ID: <217012.patch.1eb5701430a2@nixpkgs.nixlore.dev>
In-Reply-To: <217012@nixpkgs.nixlore.dev>
References: <217012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217012/commits/1eb5701430a20e552ef639aef30ff817902b72c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c10ebcc8139fbd5012a25f6f6c8eb8f481b81d7b)
---
 pkgs/tools/graphics/ploticus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index cecdce184dad..66b0fb1cb42d 100644
--- a/pkgs/tools/graphics/ploticus/default.nix
+++ b/pkgs/tools/graphics/ploticus/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   '';
 
   passthru.tests = {
-    simple = runCommand "${pname}-prefab-test" {
+    prefab = runCommand "${pname}-prefab-test" {
       buildInputs = [ finalAttrs.finalPackage ];
     } ''
       # trivial test to see if the prefab path munging works
