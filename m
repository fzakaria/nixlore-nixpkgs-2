From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] update buildPhase
Date: Fri, 07 Apr 2023 08:23:42 +0000
Message-ID: <225129.patch.bef2c1f278f9@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/bef2c1f278f9197ada2acfdd011f75d3df4da5d5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 2bd82b8aaef1..1cb2b441e00f 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -19,7 +19,6 @@ stdenvNoCC.mkDerivation rec {
   buildPhase = ''
     runHook preBuild
 
-    patchShebangs .
     substituteInPlace composer.json \
       --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
       --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
@@ -44,7 +43,7 @@ stdenvNoCC.mkDerivation rec {
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "sha256-xNxhmPgdYLWxzmYk6srVEFwe39EfPDS79yuIuTxVDGY=";
+  outputHash = "sha256-UCXrSXcNHHnVOizm0U099iwGEGWkpFZe0NyoKRJ0jaA=";
 
   meta = {
     description = "Mainly a PHP Language Server";
