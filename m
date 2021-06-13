From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] php.extensions.redis: 5.3.3 -> 5.3.4
Date: Sun, 13 Jun 2021 10:28:10 +0000
Message-ID: <126743.patch.460f69e00084@nixpkgs.nixlore.dev>
In-Reply-To: <126743@nixpkgs.nixlore.dev>
References: <126743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126743/commits/460f69e000842703776e1ef83cf03cae4ad46b0e
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 867a4d38d709853595f8472179df5c781b5d3135)
---
 pkgs/development/php-packages/redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
index fedc7a7ffde2..255e58cae2ef 100644
--- a/pkgs/development/php-packages/redis/default.nix
+++ b/pkgs/development/php-packages/redis/default.nix
@@ -3,8 +3,8 @@
 buildPecl {
   pname = "redis";
 
-  version = "5.3.3";
-  sha256 = "sha256-N3iRYeFkzVIjmjDJojjaYf7FyDlc2sOFtu2PDFD9kvA=";
+  version = "5.3.4";
+  sha256 = "1k5l7xxb06rlwq9jbmbbr03pc74d75vgv7h5bqjkbwan6dphafab";
 
   internalDeps = with php.extensions; [
     session
