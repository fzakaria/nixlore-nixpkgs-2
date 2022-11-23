From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] fix
Date: Wed, 23 Nov 2022 10:58:31 +0000
Message-ID: <202498.patch.821b65e4f212@nixpkgs.nixlore.dev>
In-Reply-To: <202498@nixpkgs.nixlore.dev>
References: <202498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202498/commits/821b65e4f21281a3bc58dd9d46ad0f3a1c042dae
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/external/external.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index b384c9b67b62..a2b02a7d53e7 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.boot.loader.external;
-  nib = pkgs.writeShellScriptBin "nixos-install-bootloader" "nixos-install-bootloader" ''
+  nib = pkgs.writeShellScriptBin "nixos-install-bootloader" ''
     ${if cfg.passBootspec then
     ''
       echo "Passing bootspec to bootloader installer"
