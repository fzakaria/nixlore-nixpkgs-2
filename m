From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] azure: Rename option virtualisation.azureImage -> virtualisation.azure.image
Date: Sun, 04 Jun 2023 08:48:34 +0000
Message-ID: <235902.patch.a3d2c717babf@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/a3d2c717babfad9441e7d7d372609b2b3fd15642
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index e386a93511b6..86a7b1a34018 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -2,7 +2,7 @@
 
 with lib;
 let
-  cfg = config.virtualisation.azureImage;
+  cfg = config.virtualisation.azure.image;
 in
 {
   imports = [
@@ -11,7 +11,7 @@ in
   ];
 
   options = {
-    virtualisation.azureImage.diskSize = mkOption {
+    virtualisation.azure.image.diskSize = mkOption {
       type = with types; either (enum [ "auto" ]) int;
       default = "auto";
       example = 2048;
