From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.snuffleupagus: restore original maintainer
Date: Tue, 11 Jul 2023 22:48:07 +0000
Message-ID: <242945.patch.16200935f366@nixpkgs.nixlore.dev>
In-Reply-To: <242945@nixpkgs.nixlore.dev>
References: <242945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242945/commits/16200935f366ae72a47597bbcd1bd8b9f997df84
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/snuffleupagus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index 1fa1f4475ee4..264df9fddb29 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -45,6 +45,6 @@ buildPecl rec {
     description = "Security module for php7 and php8 - Killing bugclasses and virtual-patching the rest!";
     homepage = "https://github.com/jvoisin/snuffleupagus";
     license = lib.licenses.lgpl3Only;
-    maintainers = lib.teams.php.members;
+    maintainers = lib.teams.php.members ++ [ lib.maintainers.zupo ];
   };
 }
