From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcef: 100.0.24 -> 101.0.15
Date: Tue, 03 May 2022 12:30:49 +0000
Message-ID: <171395.patch.fa6cf4f59d3c@nixpkgs.nixlore.dev>
In-Reply-To: <171395@nixpkgs.nixlore.dev>
References: <171395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171395/commits/fa6cf4f59d3cc417bfc2680d31cb93257fbc41ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index bbc39a111b81..fea0295f732b 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -70,17 +70,17 @@ let
       projectArch = "x86_64";
     };
   };
-  platforms."aarch64-linux".sha256 = "0gmnmr0zn2ffn7xbhmfh6rhmwmxy5zzlj0s3lyp99knjn47lg2fg";
-  platforms."i686-linux".sha256 = "1lp2z9db89qk2wh900c2dzlhflwmcbmp4m7xnlj04pq4q2kgfm9p";
-  platforms."x86_64-linux".sha256 = "1ljrp0iky7rrj04sbqicrg1jr938xnid6jlirbf7gwlmzliz3wfs";
+  platforms."aarch64-linux".sha256 = "1zdy3cm8avc6d4089a15w0yjhxw9mbdfyxf2hc0y0gy4bbwr3mb4";
+  platforms."i686-linux".sha256 = "08msbhj2l2m0h7f14wdmn3wz6inpgl1piz2f4ya8rkwrddxpv6n9";
+  platforms."x86_64-linux".sha256 = "0q72wym88ylph03m5xlzg0yzrqyx6496dhg2jdvlvs91x746bc3q";
 
   platformInfo = builtins.getAttr stdenv.targetPlatform.system platforms;
 in
 stdenv.mkDerivation rec {
   pname = "cef-binary";
-  version = "100.0.24";
-  gitRevision = "0783cf8";
-  chromiumVersion = "100.0.4896.127";
+  version = "101.0.15";
+  gitRevision = "ca159c5";
+  chromiumVersion = "101.0.4951.54";
 
   src = fetchurl {
     url = "https://cef-builds.spotifycdn.com/cef_binary_${version}+g${gitRevision}+chromium-${chromiumVersion}_${platformInfo.platformStr}_minimal.tar.bz2";
