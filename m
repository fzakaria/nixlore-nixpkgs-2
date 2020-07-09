From: "Leo Gaskin" <leo.gaskin@brg-feldkirchen.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update libmosquitto for new Netdata version
Date: Thu, 09 Jul 2020 10:21:50 +0000
Message-ID: <92782.patch.8bce22f480c8@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/8bce22f480c86a967d2cfa157d36283d5113cd13
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Schmitt <marc.schmitt@risson.space>
---
 pkgs/tools/system/netdata/mosquitto.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
index 60ebd4f62a8a..a258e5a5cae9 100644
--- a/pkgs/tools/system/netdata/mosquitto.nix
+++ b/pkgs/tools/system/netdata/mosquitto.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mosquitto";
-  version = "1.6.8_Netdata-4";
+  version = "1.6.8_Netdata-5";
 
   src = fetchFromGitHub {
     owner = "netdata";
     repo = "mosquitto";
     rev = "v.${version}";
-    sha256 = "06vb9pndw3zwfnh4a8rwafdkrz00kq01vngl0zq32y74h16pp2zb";
+    sha256 = "0ayxnf0wa1nq52ana7san62zzkcm08ss8pmpx8hzp9yi0zl5mpal";
   };
 
   buildInputs = [ c-ares libwebsockets_3_2 openssl ];
