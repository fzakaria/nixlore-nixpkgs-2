From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] profiles/all-hardware.nix: Add regulator needed for rockchip
Date: Tue, 04 May 2021 17:30:04 +0000
Message-ID: <121720.patch.9fa3e2c2a389@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/9fa3e2c2a3898717d1a32add3ff90bb9803e9930
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But not exclusive to rockchip
---
 nixos/modules/profiles/all-hardware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 31599f281095..04ee3af6600a 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -90,6 +90,7 @@ in
       "axp20x-ac-power"
       "axp20x-battery"
       "pinctrl-axp209"
+      "mp8859"
 
       # USB drivers
       "xhci-pci-renesas"
