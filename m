From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.pymatgen: 2020.12.3 -> 2020.12.18
Date: Tue, 22 Dec 2020 03:15:43 +0000
Message-ID: <107364.patch.10572ef2c687@nixpkgs.nixlore.dev>
In-Reply-To: <107364@nixpkgs.nixlore.dev>
References: <107364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107364/commits/10572ef2c687d49e96fcaeed7dd5df9d39da1374
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index ce89cb1e079e..5d9e81c34827 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -21,11 +21,11 @@
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2020.12.3";
+  version = "2020.12.18";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a7ae7aba87e88965c3e1490f5b9742c95e06150f2fc73da69647a9366dd88018";
+    sha256 = "77429b24fb05b31ccec15e133ebfe579c4e27824eccc8fe725610e971df3b4d9";
   };
 
   nativeBuildInputs = [ glibcLocales ];
