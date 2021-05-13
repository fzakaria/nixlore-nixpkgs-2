From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] Fix description for services.kubernetes.addonManager.enable (#71448)
Date: Thu, 13 May 2021 20:14:40 +0000
Message-ID: <122883.patch.8e9d803bac9f@nixpkgs.nixlore.dev>
In-Reply-To: <122883@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883/commits/8e9d803bac9faaa6fcd619ab2131375b7e2be64d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkEnableOption` already prefixes the description with
"Whether to enable"
---
 nixos/modules/services/cluster/kubernetes/addon-manager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
index f55079300b15..1378b5ccfb7a 100644
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
@@ -62,7 +62,7 @@ in
       '';
     };
 
-    enable = mkEnableOption "Whether to enable Kubernetes addon manager.";
+    enable = mkEnableOption "Kubernetes addon manager.";
   };
 
   ###### implementation
