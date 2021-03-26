From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperlike-go: unstable-2021-03-22 -> unstable-2021-03-26
Date: Fri, 26 Mar 2021 12:34:43 +0000
Message-ID: <117688.patch.ee1d429e8243@nixpkgs.nixlore.dev>
In-Reply-To: <117688@nixpkgs.nixlore.dev>
References: <117688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117688/commits/ee1d429e82433f6245b1a2954e18cf89dfa06e05
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds light controls.
---
 pkgs/tools/misc/paperlike-go/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/paperlike-go/default.nix b/pkgs/tools/misc/paperlike-go/default.nix
index 301cc81ec807..0278fb1f791d 100644
--- a/pkgs/tools/misc/paperlike-go/default.nix
+++ b/pkgs/tools/misc/paperlike-go/default.nix
@@ -5,20 +5,20 @@
 
 buildGoModule {
   pname = "paperlike-go";
-  version = "unstable-2021-03-22";
+  version = "unstable-2021-03-26";
 
   src = fetchFromGitHub {
     owner = "leoluk";
     repo = "paperlike-go";
-    rev = "a7d89fd4d4cbcec7be016860e9063676ad4cca0f";
-    sha256 = "0ym340520a0j4gvgk4x091lcz1apsv9lnwx0nnha86qvzqcy528l";
+    rev = "bd658d88ea9a3b21e1b301b96253abab7cf56d79";
+    sha256 = "1h0n2n5w5pn3r08qf6hbmiib5m71br27y66ki9ajnaa890377qaj";
   };
 
   subPackages = [ "cmd/paperlike-cli" ];
 
   vendorSha256 = "00mn0zfivxp2h77s7gmyyjp8p5a1vysn73wwaalgajymvljxxx1r";
 
-  meta = with lib; {
+  meta = {
     description = "paperlike-go is a Linux Go library and CLI utility to control a Dasung Paperlike display via I2C DDC.";
     homepage = "https://github.com/leoluk/paperlike-go";
     license = lib.licenses.asl20;
