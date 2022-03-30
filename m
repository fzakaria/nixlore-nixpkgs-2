From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 84.0.4316.42 -> 85.0.4341.18
Date: Wed, 30 Mar 2022 15:39:40 +0000
Message-ID: <166432.patch.6bc30443f2b6@nixpkgs.nixlore.dev>
In-Reply-To: <166432@nixpkgs.nixlore.dev>
References: <166432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166432/commits/6bc30443f2b6991cfeaf8cb2616b76326a4f2224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/opera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index 7c37531263fb..c01b730366ff 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -50,11 +50,11 @@ let
 in stdenv.mkDerivation rec {
 
   pname = "opera";
-  version = "84.0.4316.42";
+  version = "85.0.4341.18";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    sha256 = "sha256-ZjVuw30YfHQ69BVxPvIde6VuOcqtnXrGwhZpA26vLpw=";
+    sha256 = "sha256-dXSDRMnZTDp8+iRbW/E64XWj1Iiv50dAO5iShpw1lzk=";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
