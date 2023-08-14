From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] lib/systems: add vendors.{ibm,xilinx}
Date: Mon, 14 Aug 2023 10:14:43 +0000
Message-ID: <249090.patch.bb448a2c7ab6@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/bb448a2c7ab62ac6210b0d74c570750201d40719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 70dfea23af4f..b0f20365883f 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -221,7 +221,9 @@ rec {
   vendors = setTypes types.openVendor {
     apple = {};
     pc = {};
+    ibm = {};
     knuth = {};
+    xilinx = {};
 
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
