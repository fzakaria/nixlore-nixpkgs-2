From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update nixos/modules/services/web-apps/slskd.nix
Date: Tue, 23 May 2023 16:45:36 +0000
Message-ID: <233648.patch.8817af1e6103@nixpkgs.nixlore.dev>
In-Reply-To: <233648@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648/commits/8817af1e6103087fd48374e665a0cdc1eead29a9
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 51faaade5117..c031b3573113 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -8,7 +8,7 @@ in {
 
     rotateLogs = mkEnableOption "enable an unit and timer that will rotate logs in /var/slskd/logs";
 
-    package = mkPackageOptionMD pkgs "slskd";
+    package = mkPackageOptionMD pkgs "slskd" { };
 
     nginx = mkOption {
       type = submodule ({name, config, ...}: {
