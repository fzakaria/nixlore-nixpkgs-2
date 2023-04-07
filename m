From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] add `--no-scripts`
Date: Fri, 07 Apr 2023 08:23:40 +0000
Message-ID: <225129.patch.98cfe3cef6ae@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/98cfe3cef6ae41f642db38d2d871e5ffb5a2ed66
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 20d9a415bd32..01a4ad49c97b 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
       --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
       --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
 
-    composer install --no-interaction --optimize-autoloader --no-dev
+    composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
 
     runHook postBuild
   '';
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation rec {
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "sha256-kqwXaxNKCJNT/qWWqW2EUaM7BPlM4jrV+dGegD2J/uQ=";
+  outputHash = "sha256-xNxhmPgdYLWxzmYk6srVEFwe39EfPDS79yuIuTxVDGY=";
 
   meta = {
     description = "Mainly a PHP Language Server";
