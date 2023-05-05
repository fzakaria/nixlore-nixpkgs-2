From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] savvycan: 208 -> 213
Date: Fri, 05 May 2023 16:37:20 +0000
Message-ID: <230142.patch.be054903373d@nixpkgs.nixlore.dev>
In-Reply-To: <230142@nixpkgs.nixlore.dev>
References: <230142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230142/commits/be054903373d064a0189ca4a1469a546edd32e37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/savvycan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
index b9d791603fce..aea109549221 100644
--- a/pkgs/applications/networking/sniffers/savvycan/default.nix
+++ b/pkgs/applications/networking/sniffers/savvycan/default.nix
@@ -13,13 +13,13 @@
 stdenv.mkDerivation rec {
 
   pname = "savvycan";
-  version = "208";
+  version = "213";
 
   src = fetchFromGitHub {
     owner = "collin80";
     repo = "SavvyCAN";
     rev = "V${version}";
-    hash = "sha256-agvCl8c7LqGyIKe0K3PdzuBUqTJZtUr434134olbUMw=";
+    hash = "sha256-duITY6s/uadeBCFuG42JbLCaq7yaYv1qB8Q3GA8UJ0A=";
   };
 
   buildInputs = [ qtbase qttools qtserialbus qtserialport qtdeclarative ];
