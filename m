From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] nixos/networkd: update Netdev batmanAdvancedConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:18 +0000
Message-ID: <154207.patch.ab7d68b6a0ef@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/ab7d68b6a0efb6a8e81d0cc9fac9c4fc6140d27f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index a4021d759c90..41bb67441cc4 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -612,6 +612,8 @@ let
           "OriginatorIntervalSec"
           "GatewayBandwithDown"
           "GatewayBandwithUp"
+          "GatewayBandwidthDown"
+          "GatewayBandwidthUp"
           "RoutingAlgorithm"
         ])
         (assertValueOneOf "GatewayMode" ["off" "client" "server"])
