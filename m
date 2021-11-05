From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] libnice: added graphviz build input
Date: Fri, 05 Nov 2021 18:50:05 +0000
Message-ID: <144779.patch.8f3863ec988a@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779/commits/8f3863ec988a4ea944628f922581991f99de42aa
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added graphviz build input for compatability with meson >=0.57.2 see PR meson#8641
---
 pkgs/development/libraries/libnice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
index 87f2d7327125..42fb795d38ed 100644
--- a/pkgs/development/libraries/libnice/default.nix
+++ b/pkgs/development/libraries/libnice/default.nix
@@ -13,6 +13,7 @@
 , gupnp-igd
 , gst_all_1
 , gnutls
+, graphviz
 }:
 
 stdenv.mkDerivation rec {
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
     gtk-doc
     docbook_xsl
     docbook_xml_dtd_412
+    graphviz
   ];
 
   buildInputs = [
