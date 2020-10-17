From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] remove cfg.secret?
Date: Sat, 17 Oct 2020 20:14:07 +0000
Message-ID: <100871.patch.369762b667a3@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/369762b667a32555f770bded5f915ea0596a15c9
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index eed75c3e0843..ce2839815e88 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -81,7 +81,7 @@ in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment = {
         IPFS_CLUSTER_PATH = cfg.dataDir;
-        CLUSTER_SECRET = cfg.secret;
+        #CLUSTER_SECRET = cfg.secret;
       };
       wantedBy = [ "default.target" ];
 
