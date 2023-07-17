From: "Galen Huntington" <galen@alumni.reed.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xv: 4.1.1 -> 4.2.0
Date: Mon, 17 Jul 2023 01:45:22 +0000
Message-ID: <243885.patch.31457349fba1@nixpkgs.nixlore.dev>
In-Reply-To: <243885@nixpkgs.nixlore.dev>
References: <243885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243885/commits/31457349fba1fdc2f1206002e49548ffcaf554f1
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/xv/default.nix b/pkgs/applications/graphics/xv/default.nix
index 8b26c42b9cac..b70c96ea8d39 100644
--- a/pkgs/applications/graphics/xv/default.nix
+++ b/pkgs/applications/graphics/xv/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xv";
-  version = "4.1.1";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "jasper-software";
     repo = "xv";
     rev = "v${version}";
-    sha256 = "vwSUKWr4Hffx04ATUI58m7UOS/lVTnIVDC3ZTWRwJMM=";
+    sha256 = "TXUcdrwtPNiS7z795RbzBXzNYRADeVtF5uz4aovLo/M=";
   };
 
   nativeBuildInputs = [ cmake ];
