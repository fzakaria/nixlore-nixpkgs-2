From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/picom: mkPackageOption -> mkPackageOptionMD
Date: Thu, 10 Aug 2023 17:52:12 +0000
Message-ID: <248390.patch.94a30928952c@nixpkgs.nixlore.dev>
In-Reply-To: <248390@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390/commits/94a30928952ce432a058cb40b305ed5cb16d973f
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
