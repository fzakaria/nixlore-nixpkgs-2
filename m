From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcef: 98.1.21 -> 99.2.10
Date: Sat, 12 Mar 2022 07:44:58 +0000
Message-ID: <163786.patch.2dbb5dc0760c@nixpkgs.nixlore.dev>
In-Reply-To: <163786@nixpkgs.nixlore.dev>
References: <163786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163786/commits/2dbb5dc0760ce615e60d926b1db34128ee50b0f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index 7dfafe6bd06d..54b3771b158e 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -70,17 +70,17 @@ let
       projectArch = "x86_64";
     };
   };
-  platforms."aarch64-linux".sha256 = "0m12adzcs6xsmgnqsdc5g0xs6xmjbj560x4d9rnv9fpf1p7jv2fa";
-  platforms."i686-linux".sha256 = "00cy5kxx8hpifkwhn9qbfch7ng3crx0zb6ypllzip6qms956mama";
-  platforms."x86_64-linux".sha256 = "1f1hxx4xl0wljyrgj0m3zq47yz2cyqd52qigrkpcvavr1d2sx6m3";
+  platforms."aarch64-linux".sha256 = "07f8kxlanz1qakx9jr404hgqjn7vrqhhyqcaa9zh551sc0i6wq8r";
+  platforms."i686-linux".sha256 = "1dcq4lqsbpk6rzm6srdli69bib49ms00bqp12ywhvc69crmk3fpn";
+  platforms."x86_64-linux".sha256 = "0igx2v9iijb2c1rvhgmqfy4m6nxd7gwrs6ycbxf1lvm0xni2layd";
 
   platformInfo = builtins.getAttr stdenv.targetPlatform.system platforms;
 in
 stdenv.mkDerivation rec {
   pname = "cef-binary";
-  version = "98.1.21";
-  gitRevision = "9782362";
-  chromiumVersion = "98.0.4758.102";
+  version = "99.2.10";
+  gitRevision = "fecf7ca";
+  chromiumVersion = "99.0.4844.51";
 
   src = fetchurl {
     url = "https://cef-builds.spotifycdn.com/cef_binary_${version}+g${gitRevision}+chromium-${chromiumVersion}_${platformInfo.platformStr}_minimal.tar.bz2";
