From: "Aryeh Hillman" <aryeh.hillman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove additional `;`
Date: Mon, 10 Oct 2022 05:08:35 +0000
Message-ID: <195321.patch.23e5dd69abe2@nixpkgs.nixlore.dev>
In-Reply-To: <195321@nixpkgs.nixlore.dev>
References: <195321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195321/commits/23e5dd69abe2608f100fdd031df09532b6fa89b7
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index e748221e3f21..c6ee7a40b58d 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -23,7 +23,7 @@ in
 
   config = mkIf cfg.enable {
     assertions = [ {
-      assertion = pkgs.stdenv.hostPlatform.isx86 || pkgs.stdenv.hostPlatform.isAarch64;;
+      assertion = pkgs.stdenv.hostPlatform.isx86 || pkgs.stdenv.hostPlatform.isAarch64;
       message = "VMWare guest is not currently supported on ${pkgs.stdenv.hostPlatform.system}";
     } ];
 
