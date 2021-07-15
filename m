From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdrm: 2.4.106 -> 2.4.107
Date: Thu, 15 Jul 2021 18:14:02 +0000
Message-ID: <130296.patch.fa76e3139de1@nixpkgs.nixlore.dev>
In-Reply-To: <130296@nixpkgs.nixlore.dev>
References: <130296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130296/commits/fa76e3139de131e2e7ae342d581b0fd1a853cd6e
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdrm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index ca90750b8c24..0841c36b795f 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libdrm";
-  version = "2.4.106";
+  version = "2.4.107";
 
   src = fetchurl {
     url = "https://dri.freedesktop.org/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "1m3vwpabjg3az84vmyxi96jyd7rrqm6qkhk1gq41w5wv89aarn4j";
+    sha256 = "c554cef03b033636a975543eab363cc19081cb464595d3da1ec129f87370f888";
   };
 
   outputs = [ "out" "dev" "bin" ];
