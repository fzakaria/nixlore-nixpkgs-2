From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Rename test
Date: Sat, 18 Feb 2023 08:42:24 +0000
Message-ID: <216926.patch.c10ebcc8139f@nixpkgs.nixlore.dev>
In-Reply-To: <216926@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926/commits/c10ebcc8139fbd5012a25f6f6c8eb8f481b81d7b
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ploticus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index ff1e0311f7d0..45ea5e8f9dc5 100644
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
