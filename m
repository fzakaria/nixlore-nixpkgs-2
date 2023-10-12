From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Packages.grumphp: 1.15.0 -> 2.1.0
Date: Thu, 12 Oct 2023 11:41:19 +0000
Message-ID: <260668.patch.f5eb4b8479f4@nixpkgs.nixlore.dev>
In-Reply-To: <260668@nixpkgs.nixlore.dev>
References: <260668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260668/commits/f5eb4b8479f4e3fed479e88b30889089de78c621
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/grumphp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index c7c2d9fc323e..8d79dc1c7a82 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation (finalAttrs: {
   pname = "grumphp";
-  version = "1.15.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/phpro/grumphp/releases/download/v${finalAttrs.version}/grumphp.phar";
-    sha256 = "sha256-EqzJb7DYZb7PnebErLVI/EZLxj0m26cniZlsu1feif0=";
+    sha256 = "sha256-7HoikoxhMGivMD7HH+L1b+o9Wi4bU5npFJbVxAcqNqc=";
   };
 
   dontUnpack = true;
