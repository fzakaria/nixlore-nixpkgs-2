From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] lib/systems: add vendors.{ibm,xilinx}
Date: Wed, 31 May 2023 16:53:59 +0000
Message-ID: <235230.patch.9413a2c3a575@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/9413a2c3a575e8df60053b87646cd769197942ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index c1c38e2a7c9b..3cf12f773167 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -230,7 +230,9 @@ rec {
   vendors = setTypes types.openVendor {
     apple = {};
     pc = {};
+    ibm = {};
     knuth = {};
+    xilinx = {};
 
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
