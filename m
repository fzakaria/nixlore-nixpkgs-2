From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cachix-watch-store: fix missing reference to the module
Date: Wed, 02 Nov 2022 16:58:48 +0000
Message-ID: <199193.patch.281f5ece2cdf@nixpkgs.nixlore.dev>
In-Reply-To: <199193@nixpkgs.nixlore.dev>
References: <199193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199193/commits/281f5ece2cdf69e4e5f4485588b165d885e3b1f4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add the module to the list when I have added the module (dc529302fecd1a4cfec568524135da1a49f5640b)

(cherry picked from commit 7506fbd7f438376c33eeca94010f35c85517e25b)
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 744459bb1315..3bd30bd11bc7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1000,6 +1000,7 @@
   ./services/security/vaultwarden/default.nix
   ./services/security/yubikey-agent.nix
   ./services/system/cachix-agent/default.nix
+  ./services/system/cachix-watch-store.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
