From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erigon: 2021.09.02 -> 2021.09.03
Date: Wed, 22 Sep 2021 05:42:58 +0000
Message-ID: <138901.patch.6be4ea1b0842@nixpkgs.nixlore.dev>
In-Reply-To: <138901@nixpkgs.nixlore.dev>
References: <138901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138901/commits/6be4ea1b08422e38eed071fd7b1bd0170b51f1cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/erigon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/erigon.nix b/pkgs/applications/blockchains/erigon.nix
index 241a9b3f870e..061eef205daf 100644
--- a/pkgs/applications/blockchains/erigon.nix
+++ b/pkgs/applications/blockchains/erigon.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "erigon";
-  version = "2021.09.02";
+  version = "2021.09.03";
 
   src = fetchFromGitHub {
     owner = "ledgerwatch";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-0rWyDlZjfsZMOqAXs+mgmgz0m4oIN6bZ6Z9U4jWgR0E=";
+    sha256 = "sha256-RT/6YxNyvCjVyGE7OVELEyHGSqven6ATG/BhmcDIkfA=";
   };
 
-  vendorSha256 = "sha256-ardr+6Tz9IzSJPo9/kk7XV+2pIu6ZK3YYlp1zC/7Bno=";
+  vendorSha256 = "sha256-xViYY3JImaNW0ab7c+xTXzv58tBMcBVILRn7t1WTAWA=";
   runVend = true;
 
   # Build errors in mdbx when format hardening is enabled:
