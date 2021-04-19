From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: 1.26.6 -> 1.26.8
Date: Mon, 19 Apr 2021 12:35:06 +0000
Message-ID: <119868.patch.d9dd1100c961@nixpkgs.nixlore.dev>
In-Reply-To: <119868@nixpkgs.nixlore.dev>
References: <119868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119868/commits/d9dd1100c96112990cafa9c494321731000901f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2021-20297
---
 pkgs/tools/networking/network-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 59ac28f28b06..660fd861c1ca 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -10,11 +10,11 @@ let
   pythonForDocs = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
 in stdenv.mkDerivation rec {
   pname = "network-manager";
-  version = "1.26.6";
+  version = "1.26.8";
 
   src = fetchurl {
     url = "mirror://gnome/sources/NetworkManager/${stdenv.lib.versions.majorMinor version}/NetworkManager-${version}.tar.xz";
-    sha256 = "00wn7rjr588ipd2nc2v8d48a4rna0qlbrzkkfi5kskz7is6x4dqn";
+    sha256 = "1lcv7rxz22fxclawd6v9clm1mpl9vlvhlyfckwgbwymlfah0klp5";
   };
 
   outputs = [ "out" "dev" "devdoc" "man" "doc" ];
