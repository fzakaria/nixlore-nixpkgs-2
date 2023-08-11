From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] Merge pull request #190947 from jsoo1/jsoo1/self-deploy-tar
Date: Fri, 11 Aug 2023 18:31:48 +0000
Message-ID: <248568.patch.c95a8df6acf8@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/c95a8df6acf80b7245a0822d44ef8706741ca5d0
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/self-deploy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index d7130a13c731..327234ef1ed2 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -139,6 +139,7 @@ in
 
       path = with pkgs; [
         git
+        gnutar
         nix
       ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
