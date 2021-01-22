From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.setuptools: 50.3.1 -> 51.3.3
Date: Fri, 22 Jan 2021 16:09:00 +0000
Message-ID: <110507.patch.ac55f90442c8@nixpkgs.nixlore.dev>
In-Reply-To: <110507@nixpkgs.nixlore.dev>
References: <110507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110507/commits/ac55f90442c8c1ba7092a5b7efe360e1fc0c14e6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 12bbbb7d0e5b..d87170e62c40 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "setuptools";
-  version = "50.3.1";
+  version = "51.3.3";
 
   # Create an sdist of setuptools
   sdist = stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ let
       owner = "pypa";
       repo = pname;
       rev = "v${version}";
-      sha256 = "Z4KHB3Pv4wZPou/Vbp1DFDgDp47OTDfVChGP55GtIJE=";
+      sha256 = "012hcxhs7cb1z6nf0rh3mv03ablrha1l3w8l7kklz1hipqlw7sbs";
       name = "${pname}-${version}-source";
     };
 
