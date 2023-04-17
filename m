From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uhd: Remove unused enableSim flag
Date: Mon, 17 Apr 2023 16:45:49 +0000
Message-ID: <226676.patch.be4ae4fbfdbb@nixpkgs.nixlore.dev>
In-Reply-To: <226676@nixpkgs.nixlore.dev>
References: <226676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226676/commits/be4ae4fbfdbb44c44e74cc01b35739aecd56cf35
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/uhd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index 678236ebbefe..0658402dea1b 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -13,7 +13,6 @@
 , python3
 , enableExamples ? false
 , enableUtils ? false
-, enableSim ? false
 , libusb1
 , enableDpdk ? false
 , dpdk
