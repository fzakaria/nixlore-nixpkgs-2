From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jicofo: 1.0-612 -> 1.0-690
Date: Sat, 13 Feb 2021 01:31:38 +0000
Message-ID: <112957.patch.6a03a2ffbcdf@nixpkgs.nixlore.dev>
In-Reply-To: <112957@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957/commits/6a03a2ffbcdfbce51ab41b6fc26ba4a727a89001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jicofo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 520ee4f77213..49e40713a0a4 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jicofo";
-  version = "1.0-612";
+  version = "1.0-690";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "0xv3p2h8g1jwcmxljdpz08d6dsz543mznp0nwgb6vr93faz8kc81";
+    sha256 = "1w5nz2p6scd7w0ac93vhxlk5i8in5160c0icwl27m4x4km9xf6al";
   };
 in
 stdenv.mkDerivation {
