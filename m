From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erigon: 2022.02.04 -> 2022.03.01
Date: Wed, 16 Mar 2022 03:18:50 +0000
Message-ID: <164350.patch.22f1100b341b@nixpkgs.nixlore.dev>
In-Reply-To: <164350@nixpkgs.nixlore.dev>
References: <164350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164350/commits/22f1100b341bb367452bd271abb49ea4e5de707d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/erigon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/erigon.nix b/pkgs/applications/blockchains/erigon.nix
index 22f2c9709353..8570b52aee56 100644
--- a/pkgs/applications/blockchains/erigon.nix
+++ b/pkgs/applications/blockchains/erigon.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "erigon";
-  version = "2022.02.04";
+  version = "2022.03.01";
 
   src = fetchFromGitHub {
     owner = "ledgerwatch";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-86a1VtVyTRKpY41fAHskUfPZpXUutpyvxlRLhkiHTZ0=";
+    sha256 = "sha256-me+TQdS2OwmdBAGGYWfseybHkHOKPzo5IocKoU1qTxw=";
   };
 
-  vendorSha256 = "sha256-P3jdK+ubBHusTL4eWlA/TDJIrbuV17tL8Cv6c3ubjlc=";
+  vendorSha256 = "sha256-bN7MpIzElsG9lMTxPH/j6ILEMPDTJGgmPKLlXopFy/U=";
   proxyVendor = true;
 
   # Build errors in mdbx when format hardening is enabled:
