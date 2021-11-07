From: "Alex Martens" <alexmgit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apycula: 0.0.1a11 -> 0.0.1a12
Date: Sun, 07 Nov 2021 17:17:14 +0000
Message-ID: <144994.patch.3f57cc798af7@nixpkgs.nixlore.dev>
In-Reply-To: <144994@nixpkgs.nixlore.dev>
References: <144994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144994/commits/3f57cc798af7bdc2bd21f2fbf3edaaf3d72d950b
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apycula/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
index 0f86c103c27d..0e4e1b17dae2 100644
--- a/pkgs/development/python-modules/apycula/default.nix
+++ b/pkgs/development/python-modules/apycula/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "apycula";
-  version = "0.0.1a11";
+  version = "0.0.1a12";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit version;
     pname = "Apycula";
-    sha256 = "0fwk1pgphpgj0lazjy40ii08xq2qi6bvrfc30rwfj52yff1s9akn";
+    sha256 = "0qhnh049q4mafnvax6jx3s1q5vf8a8y5q7j1faz04c4sa45zamjc";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
