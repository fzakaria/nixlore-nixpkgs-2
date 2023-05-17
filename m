From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] n98-magerun2: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:07 +0000
Message-ID: <232450.patch.33c2e8a8193f@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/33c2e8a8193f6999154bd78eacde7d4009eedaa9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/n98-magerun2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/n98-magerun2/default.nix b/pkgs/development/tools/misc/n98-magerun2/default.nix
index 0a728ecd303f..ff78bc914cc1 100644
--- a/pkgs/development/tools/misc/n98-magerun2/default.nix
+++ b/pkgs/development/tools/misc/n98-magerun2/default.nix
@@ -11,7 +11,7 @@ php80.buildComposerProject (finalAttrs: {
     sha256 = "sha256-nONON259eYPtuJLaBOdMfZ62NVc1e8BYHKhpsqxoLJ8=";
   };
 
-  vendorHash = "sha256-OrL/2/InvI1FLaEzEdRe3MngtFlU++RC7lZbiqdWY9k=";
+  vendorHash = "sha256-qBBJKEwZQ7Y0f61CfUCr77bVkYKJw0tF2KkzH+UbWd4=";
 
   meta = with lib; {
     description = "The swiss army knife for Magento2 developers";
@@ -19,5 +19,6 @@ php80.buildComposerProject (finalAttrs: {
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
     maintainers = teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
