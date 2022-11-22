From: "gp2112" <me@guip.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i2p: 1.9.0 -> 2.0.0
Date: Tue, 22 Nov 2022 01:09:23 +0000
Message-ID: <202275.patch.531a8c8be777@nixpkgs.nixlore.dev>
In-Reply-To: <202275@nixpkgs.nixlore.dev>
References: <202275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202275/commits/531a8c8be77736dd8212e4c394d1e5998c49dd9f
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/i2p/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index e835007fdc5b..2eb1cd953540 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "i2p";
-  version = "1.9.0";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://files.i2p-projekt.de/${version}/i2psource_${version}.tar.bz2";
-    sha256 = "sha256-V/YYFQmMNVk9ft4wX5i5AVxMYTxyIxrQhOaAaj4qo3E=";
+    sha256 = "sha256-HVCDHnKo8TnMQ9VYTBnKSFgNcvGJSDdom/ZEwpnfkJk=";
   };
 
   buildInputs = [ jdk ant gettext which ];
