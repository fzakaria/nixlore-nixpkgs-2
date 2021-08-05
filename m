From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <laszlo.vasko@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1
Date: Thu, 05 Aug 2021 19:38:03 +0000
Message-ID: <132811.patch.5fe5522a675d@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811/commits/5fe5522a675df0d4792580be48da9e4485b291ee
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to get it in-line with `unbound`
---
 pkgs/tools/networking/unbound/python.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
index 77c1e02c045c..19d70a71ee7a 100644
--- a/pkgs/tools/networking/unbound/python.nix
+++ b/pkgs/tools/networking/unbound/python.nix
@@ -4,11 +4,11 @@ let
   inherit (pythonPackages) python;
 in stdenv.mkDerivation rec {
   pname = "pyunbound";
-  version = "1.9.3";
+  version = "1.13.1";
 
   src = fetchurl {
     url = "http://unbound.net/downloads/unbound-${version}.tar.gz";
-    sha256 = "1ykdy62sgzv33ggkmzwx2h0ifm7hyyxyfkb4zckv7gz4f28xsm8v";
+    sha256 = "sha256-hQTZe4/FvYlzRcldEW4O4N34yP+ZWQqytL0TJ4yfULg=";
   };
 
   buildInputs = [ openssl expat libevent swig python ];
