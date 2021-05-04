From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] profiles/all-hardware.nix: Add support for Raspberry Pi 4 USB
Date: Tue, 04 May 2021 17:30:02 +0000
Message-ID: <121720.patch.70205bd13c8e@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/70205bd13c8e790148158e08716f0820b9c309b6
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/all-hardware.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index e3ec50f9e789..30e7983b248f 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -68,6 +68,10 @@ in
       # PWM for the backlight
       "pwm-sun4i"
 
+      # Broadcom
+
+      "pcie-brcmstb"
+
       # Misc. uncategorized hardware
 
       # Used for some platform's integrated displays
@@ -79,6 +83,9 @@ in
       "axp20x-battery"
       "pinctrl-axp209"
 
+      # USB drivers
+      "xhci-pci-renesas"
+
       # Misc "weak" dependencies
       "analogix-anx6345" # For DP or eDP (e.g. integrated display)
     ];
