From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] typo in maintainers
Date: Mon, 23 Jan 2023 11:25:29 +0000
Message-ID: <212249.patch.d2959aa767c8@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/d2959aa767c85b3e2f788b858b9b2e1fd18c0e61
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/n98-magerun/default.nix  | 2 +-
 pkgs/development/php-packages/n98-magerun2/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/n98-magerun/default.nix b/pkgs/development/php-packages/n98-magerun/default.nix
index f9b416045dec..8f9519c39548 100644
--- a/pkgs/development/php-packages/n98-magerun/default.nix
+++ b/pkgs/development/php-packages/n98-magerun/default.nix
@@ -31,6 +31,6 @@ mkDerivation {
     license = licenses.mit;
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
-    maintainers = teams.php.member;
+    maintainers = teams.php.members;
   };
 }
diff --git a/pkgs/development/php-packages/n98-magerun2/default.nix b/pkgs/development/php-packages/n98-magerun2/default.nix
index 6cc685e9363a..cf921075c961 100644
--- a/pkgs/development/php-packages/n98-magerun2/default.nix
+++ b/pkgs/development/php-packages/n98-magerun2/default.nix
@@ -31,6 +31,6 @@ mkDerivation {
     license = licenses.mit;
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
-    maintainers = teams.php.member;
+    maintainers = teams.php.members;
   };
 }
