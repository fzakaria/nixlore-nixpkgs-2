From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] phpPackages.psalm: set meta.mainProgram
Date: Mon, 08 Aug 2022 01:30:49 +0000
Message-ID: <185618.patch.add26571a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <185618@nixpkgs.nixlore.dev>
References: <185618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185618/commits/add26571a4a1dc2e8d3ed3a7b9aa8652df51da10
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psalm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index e3f291452628..f2b7cb131a02 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -28,6 +28,7 @@ mkDerivation {
     description = "A static analysis tool for finding errors in PHP applications";
     license = licenses.mit;
     homepage = "https://github.com/vimeo/psalm";
+    mainProgram = "psalm";
     maintainers = teams.php.members;
   };
 }
