From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Modified maintainers
Date: Mon, 23 Jan 2023 11:25:28 +0000
Message-ID: <212249.patch.a5c2fbb9af2c@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/a5c2fbb9af2c0e656277a01e9278c62dc9737f8c
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/n98-magerun/default.nix  | 2 +-
 pkgs/development/php-packages/n98-magerun2/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/n98-magerun/default.nix b/pkgs/development/php-packages/n98-magerun/default.nix
index 6768ea6e796d..f9b416045dec 100644
--- a/pkgs/development/php-packages/n98-magerun/default.nix
+++ b/pkgs/development/php-packages/n98-magerun/default.nix
@@ -31,6 +31,6 @@ mkDerivation {
     license = licenses.mit;
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
-    maintainers = with maintainers; [ offline ] ++ teams.php.members;
+    maintainers = teams.php.member;
   };
 }
diff --git a/pkgs/development/php-packages/n98-magerun2/default.nix b/pkgs/development/php-packages/n98-magerun2/default.nix
index 0b795c3e6b36..6cc685e9363a 100644
--- a/pkgs/development/php-packages/n98-magerun2/default.nix
+++ b/pkgs/development/php-packages/n98-magerun2/default.nix
@@ -31,6 +31,6 @@ mkDerivation {
     license = licenses.mit;
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
-    maintainers = with maintainers; [ offline ] ++ teams.php.members;
+    maintainers = teams.php.member;
   };
 }
