From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python37Packages.flufl_i18n: 2.0.2 -> 3.1.3
Date: Mon, 07 Dec 2020 00:36:11 +0000
Message-ID: <106121.patch.ca8c88a3d6e2@nixpkgs.nixlore.dev>
In-Reply-To: <106121@nixpkgs.nixlore.dev>
References: <106121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106121/commits/ca8c88a3d6e268313c6768d5a58ab5868d57e8b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/i18n.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/i18n.nix b/pkgs/development/python-modules/flufl/i18n.nix
index 6e8d77bf4f81..3bd2966fad59 100644
--- a/pkgs/development/python-modules/flufl/i18n.nix
+++ b/pkgs/development/python-modules/flufl/i18n.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "flufl.i18n";
-  version = "2.0.2";
+  version = "3.1.3";
 
   propagatedBuildInputs = [ atpublic ];
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1csgds59nx0ann9v2alqr69lakp1cnc1ikmbgn96l6n23js7c2ah";
+    sha256 = "dcca738be27f2c43ddf6f9307667a17478353190071f38a9f92c9af8d2252ba4";
   };
 }
