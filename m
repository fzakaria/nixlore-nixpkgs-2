From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyjet: 1.8.2 -> 1.9.0
Date: Sat, 02 Jul 2022 11:38:50 +0000
Message-ID: <179898.patch.f43a279d890c@nixpkgs.nixlore.dev>
In-Reply-To: <179898@nixpkgs.nixlore.dev>
References: <179898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179898/commits/f43a279d890c361e784de26c21ce51bf9b73e463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyjet/default.nix b/pkgs/development/python-modules/pyjet/default.nix
index 608bacf06765..ed23eba4c264 100644
--- a/pkgs/development/python-modules/pyjet/default.nix
+++ b/pkgs/development/python-modules/pyjet/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "pyjet";
-  version = "1.8.2";
+  version = "1.9.0";
 
   # tests not included in pypi tarball
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-0EI/dbanVDvILawnnK/Ce/5n/cD4Fv7VQEZfF9yPQio=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-0g0fCf0FIwde5Vsc/BJxjgMcs5llpD8JqOgFbMjOooc=";
   };
 
   nativeBuildInputs = [ cython ];
