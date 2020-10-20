From: "Sridhar Ratnakumar" <srid@srid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 68.0.3618.63 -> 71.0.3770.271
Date: Tue, 20 Oct 2020 22:07:54 +0000
Message-ID: <101220.patch.5520b573593c@nixpkgs.nixlore.dev>
In-Reply-To: <101220@nixpkgs.nixlore.dev>
References: <101220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101220/commits/5520b573593cf12f58b03087cc195dfbd8e27e72
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/opera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index eefe7af26a1b..f991ae2c15f6 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -47,11 +47,11 @@ let
 in stdenv.mkDerivation rec {
 
   pname = "opera";
-  version = "68.0.3618.63";
+  version = "71.0.3770.271";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    sha256 = "1643043ywz94x2yr7xyw7krfq53iwkr8qxlbydzq6zb2zina7jxd";
+    sha256 = "16jgwpbmsgn03vd8i63mckpk1lqr1cv9rg9ah3g58zff6fpk1mna";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
