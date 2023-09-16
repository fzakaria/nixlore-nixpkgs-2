From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] fixup! nixos/virtualisation/qemu-vm: add support for arbitrary firmwares
Date: Sat, 16 Sep 2023 02:07:37 +0000
Message-ID: <255404.patch.e61363d23fdb@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/e61363d23fdb0119df19b2bb1f7254c5f5ceb93f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3dc376c12f83..ecd6b52a766c 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -885,8 +885,8 @@ in
     virtualisation.uboot = {
       package = mkOption {
         type = types.package;
-        default = pkgs.ubootQemuX86;
-        description = lib.mdDoc "U-Boot firmware package, defaults to QEMU x86 one";
+        default = pkgs.ubootQemuX8664;
+        description = lib.mdDoc "U-Boot firmware package, defaults to QEMU x86_64 one";
       };
 
       firmware = mkOption {
