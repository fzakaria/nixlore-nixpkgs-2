From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] qca6174-firmware: pin down commit
Date: Sat, 20 Jun 2020 11:11:17 +0000
Message-ID: <91160.patch.6ba1e22e3fc4@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/6ba1e22e3fc48634bd6beab7af26de5330f7621f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 dell/xps/13-9360/qca6174-firmware.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/dell/xps/13-9360/qca6174-firmware.nix b/dell/xps/13-9360/qca6174-firmware.nix
index 930107dffe87..c5da6c183280 100644
--- a/dell/xps/13-9360/qca6174-firmware.nix
+++ b/dell/xps/13-9360/qca6174-firmware.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
   target = "QCA6174";
 
   src = fetchurl {
-    url = "https://github.com/kvalo/ath10k-firmware/raw/master/${target}/hw3.0/${branch}/firmware-6.bin_RM.${version}-QCARMSWP-1";
+    url = "https://github.com/kvalo/ath10k-firmware/raw/952afa4949cb34193040cd4e7441e1aee50ac731/${target}/hw3.0/${branch}/firmware-6.bin_RM.${version}-QCARMSWP-1";
     sha256 = "01vvz3qhqw5l3yilcqgk1spk4y9k4qy7na7a57cbl037r231szdh";
   };
 
