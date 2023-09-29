From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/picom: mkPackageOption -> mkPackageOptionMD
Date: Fri, 29 Sep 2023 05:01:36 +0000
Message-ID: <257963.patch.5014dad55b20@nixpkgs.nixlore.dev>
In-Reply-To: <257963@nixpkgs.nixlore.dev>
References: <257963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257963/commits/5014dad55b205c3ec8d09e4a80fe6a6499b27d84
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94a30928952ce432a058cb40b305ed5cb16d973f)
---
 nixos/modules/services/x11/picom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 01db5a7cd4d4..91463724c072 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -61,7 +61,7 @@ in {
       '';
     };
 
-    package = mkPackageOption pkgs "picom" { };
+    package = mkPackageOptionMD pkgs "picom" { };
 
     fade = mkOption {
       type = types.bool;
