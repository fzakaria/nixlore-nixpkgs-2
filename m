From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remmove whitespaces
Date: Fri, 25 Sep 2020 12:14:04 +0000
Message-ID: <98743.patch.0f61cc460324@nixpkgs.nixlore.dev>
In-Reply-To: <98743@nixpkgs.nixlore.dev>
References: <98743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98743/commits/0f61cc4603247f98d8c23873a6980663b4ef94c7
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index e9460ca32761..6f09586cd907 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -75,7 +75,7 @@ in
     virtualisation.docker = mkIf cfg.docker {
       enable = mkDefault true;
     };
-    
+
     boot.kernelModules = [ "ip_conntrack" ];
 
     systemd.services.k3s = {
