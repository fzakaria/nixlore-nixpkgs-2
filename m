From: "Leo Gaskin" <leo.gaskin@brg-feldkirchen.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Remove redundant semicolons
Date: Thu, 09 Jul 2020 10:21:49 +0000
Message-ID: <92782.patch.b60cf82facf5@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/b60cf82facf5cf309d330fd4f8039eb9b4aa968b
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 02f2a769ae79..8e29bbce63ba 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -63,8 +63,8 @@ in stdenv.mkDerivation rec {
 
   preConfigure = optionalString withCloud ''
     mkdir -p externaldeps
-    cp -r "${mosquitto}/lib" externaldeps/mosquitto;
-    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets;
+    cp -r "${mosquitto}/lib" externaldeps/mosquitto
+    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets
   '' + optionalString (!stdenv.isDarwin) ''
     substituteInPlace collectors/python.d.plugin/python_modules/third_party/lm_sensors.py \
       --replace 'ctypes.util.find_library("sensors")' '"${lm_sensors.out}/lib/libsensors${stdenv.hostPlatform.extensions.sharedLibrary}"'
