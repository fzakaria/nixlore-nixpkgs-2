From: "Nicolai Kellerer" <nicolai@kellerer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.numpy: 1.19.1 -> 1.19.2
Date: Thu, 22 Oct 2020 13:26:45 +0000
Message-ID: <101372.patch.7f66955d579f@nixpkgs.nixlore.dev>
In-Reply-To: <101372@nixpkgs.nixlore.dev>
References: <101372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101372/commits/7f66955d579f211d8b0324fa0da0a951de2a1805
X-GitHub-Login: nbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 9502cdc5b0a0..1e4885845784 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -39,13 +39,13 @@ let
   };
 in buildPythonPackage rec {
   pname = "numpy";
-  version = "1.19.1";
+  version = "1.19.2";
   format = "pyproject.toml";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "b8456987b637232602ceb4d663cb34106f7eb780e247d51a260b84760fd8f491";
+    sha256 = "0k28m123rc0jy9srg6f9wk80bdwpc5rxwzddcmq554z7w4q0fc8d";
   };
 
   nativeBuildInputs = [ gfortran pytest cython setuptoolsBuildHook ];
