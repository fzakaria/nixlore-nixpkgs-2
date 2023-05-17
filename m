From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] n98-magerun: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:06 +0000
Message-ID: <232450.patch.5296851a8847@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/5296851a8847f073579106b71dd0b2f6c3c335a2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/n98-magerun/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/n98-magerun/default.nix b/pkgs/development/tools/misc/n98-magerun/default.nix
index 55b62f870442..a3dd4f432b90 100644
--- a/pkgs/development/tools/misc/n98-magerun/default.nix
+++ b/pkgs/development/tools/misc/n98-magerun/default.nix
@@ -11,7 +11,7 @@ php80.buildComposerProject (finalAttrs: {
     sha256 = "sha256-/RffdYgl2cs8mlq4vHtzUZ6j0viV8Ot/cB/cB1dstFM=";
   };
 
-  vendorHash = "sha256-bVRjCM+WZX3lLBXcISM0OlNoIWU8UvD8fDzs3GNo5Ws=";
+  vendorHash = "sha256-Kc+7bqUGR7sfiUQZCgg0G9Yny9TfRo9avdhp8Ck04Ko=";
 
   meta = with lib; {
     description = "The swiss army knife for Magento1/OpenMage developers";
@@ -19,5 +19,6 @@ php80.buildComposerProject (finalAttrs: {
     homepage = "https://magerun.net/";
     changelog = "https://magerun.net/category/magerun/";
     maintainers = teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
