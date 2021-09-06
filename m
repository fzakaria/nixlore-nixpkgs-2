From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cupy: 8.6.0 -> 9.4.0
Date: Mon, 06 Sep 2021 09:43:39 +0000
Message-ID: <136873.patch.f9119539a549@nixpkgs.nixlore.dev>
In-Reply-To: <136873@nixpkgs.nixlore.dev>
References: <136873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136873/commits/f9119539a5490b25d1b62d32f0e58a1c52ddec89
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 6a072ab8e1a7..13150902e555 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "cupy";
-  version = "8.6.0";
+  version = "9.4.0";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f3ed02ba18e38b4f3ed2c324fa08967e6714f59357ccb0b28badd9572e77500b";
+    sha256 = "sha256:1mav8ddaj4y5vh9vaig9s6k4qwapssl8ic6si1l2zs2il0rvs0j4";
   };
 
   preConfigure = ''
