From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: Fix warning message
Date: Sun, 14 Aug 2022 10:50:09 +0000
Message-ID: <186626.patch.6851adc178d5@nixpkgs.nixlore.dev>
In-Reply-To: <186626@nixpkgs.nixlore.dev>
References: <186626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186626/commits/6851adc178d5048cec2f96bd7915449d69a9e651
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4c764ae098c4..6bfae74f6366 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -783,7 +783,7 @@ in
           for more frequent garbage collection.
 
           If you really need this combination, you can set ${opt.writableStore}
-          explicitly to false, incur the cost and make this warning go away.
+          explicitly to true, incur the cost and make this warning go away.
           Otherwise, we recommend
 
             ${opt.writableStore} = false;
