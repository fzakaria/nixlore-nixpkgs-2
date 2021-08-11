From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] svls: 0.1.27 -> 0.1.28
Date: Wed, 11 Aug 2021 00:20:47 +0000
Message-ID: <133443.patch.2c94a5efded2@nixpkgs.nixlore.dev>
In-Reply-To: <133443@nixpkgs.nixlore.dev>
References: <133443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133443/commits/2c94a5efded2cefb181aa0c0746d014d1a7931fb
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/svls/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/svls/default.nix b/pkgs/development/tools/misc/svls/default.nix
index 13b529147995..b0ab98515d05 100644
--- a/pkgs/development/tools/misc/svls/default.nix
+++ b/pkgs/development/tools/misc/svls/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "svls";
-  version = "0.1.27";
+  version = "0.1.28";
 
   src = fetchFromGitHub {
     owner = "dalance";
     repo = "svls";
     rev = "v${version}";
-    sha256 = "sha256-+/4D0pRZs1Gy6DJnsDZA8wWi1FKhr7gRS0oq1TyWpuE=";
+    sha256 = "0k3njqdhcbgj6l1rwyk6crylpwzgg70fsh5yfgp4p2zvynw4hrx2";
   };
 
-  cargoSha256 = "sha256-xkRlUXlkXQwvzIuhExf+tSSBi+8BZv58btvln05UI+k=";
+  cargoSha256 = "0aj5d0ca70ggiarjkrj4z34zbdpwlhbsssqf3l9ypblqhfvq2wvl";
 
   meta = with lib; {
     description = "SystemVerilog language server";
