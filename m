From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iay: Fix package option description
Date: Thu, 05 Jan 2023 17:23:44 +0000
Message-ID: <209188.patch.ce879e907288@nixpkgs.nixlore.dev>
In-Reply-To: <209188@nixpkgs.nixlore.dev>
References: <209188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209188/commits/ce879e9072881ae6a5467f9531cf447488fb5015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/iay.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
index 1fa00e43795a..d770858c7c0d 100644
--- a/nixos/modules/programs/iay.nix
+++ b/nixos/modules/programs/iay.nix
@@ -6,7 +6,7 @@ let
 in {
   options.programs.iay = {
     enable = mkEnableOption (lib.mdDoc "iay");
-    package = mkPackageOption pkgs "iay" {};
+    package = mkPackageOption pkgs (lib.mkDoc "iay") {};
 
     minimalPrompt = mkOption {
       type = types.bool;
