From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: 778 -> 779
Date: Sun, 13 Dec 2026 22:30:22 +0000
Message-ID: <602090.patch.b90ddec7b4be@nixpkgs.nixlore.dev>
In-Reply-To: <602090@nixpkgs.nixlore.dev>
References: <602090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602090/commits/b90ddec7b4be4eb0344d202c14d8513dc9501545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index e9fbd55010e3..18392c97a436 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "778";
+  version = "779";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-+jpi2g7oHJqQrgKFB8Nk1nTvsqrQzvcPAKus61wf6r4=";
+    hash = "sha256-ogSIs+QDVVuRec5lrYivwOrdWUFEYO24EIM2k2s19sM=";
   };
 
   nativeBuildInputs = [
