From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] phpPackages.phpstan: set meta.mainProgram
Date: Mon, 08 Aug 2022 01:30:50 +0000
Message-ID: <185618.patch.90e35046243d@nixpkgs.nixlore.dev>
In-Reply-To: <185618@nixpkgs.nixlore.dev>
References: <185618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185618/commits/90e35046243d93b2c81b7fec192ee7e79cd4b8c7
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpstan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/phpstan/default.nix b/pkgs/development/php-packages/phpstan/default.nix
index f164bae091ce..ab62cc0f8bd2 100644
--- a/pkgs/development/php-packages/phpstan/default.nix
+++ b/pkgs/development/php-packages/phpstan/default.nix
@@ -35,6 +35,7 @@ mkDerivation {
     '';
     license = licenses.mit;
     homepage = "https://github.com/phpstan/phpstan";
+    mainProgram = "phpstan";
     maintainers = teams.php.members;
   };
 }
