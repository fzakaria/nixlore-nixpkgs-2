From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.phpcs: set meta.mainProgram
Date: Mon, 08 Aug 2022 01:30:51 +0000
Message-ID: <185618.patch.7832e7b81035@nixpkgs.nixlore.dev>
In-Reply-To: <185618@nixpkgs.nixlore.dev>
References: <185618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185618/commits/7832e7b81035e3a8816f02da0e8ac29fd74140bf
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpcs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/phpcs/default.nix b/pkgs/development/php-packages/phpcs/default.nix
index 877f587717da..edba3596d5b0 100644
--- a/pkgs/development/php-packages/phpcs/default.nix
+++ b/pkgs/development/php-packages/phpcs/default.nix
@@ -28,6 +28,7 @@ mkDerivation {
     description = "PHP coding standard tool";
     license = licenses.bsd3;
     homepage = "https://squizlabs.github.io/PHP_CodeSniffer/";
+    mainProgram = "phpcs";
     maintainers = with maintainers; [ javaguirre ] ++ teams.php.members;
   };
 }
