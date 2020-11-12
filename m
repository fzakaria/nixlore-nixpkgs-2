From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward1: 0.2.38 -> 0.4.4
Date: Thu, 12 Nov 2020 20:20:14 +0000
Message-ID: <103641.patch.69300bba326e@nixpkgs.nixlore.dev>
In-Reply-To: <103641@nixpkgs.nixlore.dev>
References: <103641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103641/commits/69300bba326eff2ab83f3d635191a78149320701
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward1/default.nix b/pkgs/development/python-modules/awkward1/default.nix
index 591035461857..0f2243645e0d 100644
--- a/pkgs/development/python-modules/awkward1/default.nix
+++ b/pkgs/development/python-modules/awkward1/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "awkward1";
-  version = "0.2.38";
+  version = "0.4.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f25db4920677029a92e92b994f1056902724b6a947549254c1446bdc6e388671";
+    sha256 = "72b63e25c1c0d85ee4b36b094c7103ef0e40678265eb1e240322ee19fe334368";
   };
 
   nativeBuildInputs = [ cmake ];
