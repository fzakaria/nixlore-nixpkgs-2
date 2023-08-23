From: "Technofab" <admin@technofab.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: remove duplicate tries attr
Date: Wed, 23 Aug 2023 09:23:08 +0000
Message-ID: <250937.patch.78c1f089e0d9@nixpkgs.nixlore.dev>
In-Reply-To: <250937@nixpkgs.nixlore.dev>
References: <250937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250937/commits/78c1f089e0d9c8a9f0c8da25a4480b9afaebf815
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 41c3262333c46..d600347548689 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -28,7 +28,7 @@ let
 
     tries = if cfg.tries == null then 0 else cfg.tries;
 
-    inherit (cfg) consoleMode graceful tries;
+    inherit (cfg) consoleMode graceful;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
 
