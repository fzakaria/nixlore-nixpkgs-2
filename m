From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.Markups: 3.1.1 -> 3.0.0
Date: Wed, 28 Apr 2021 12:30:40 +0000
Message-ID: <121017.patch.b4b45f31be50@nixpkgs.nixlore.dev>
In-Reply-To: <121017@nixpkgs.nixlore.dev>
References: <121017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121017/commits/b4b45f31be50d1002416859f0b75ff0706fb8187
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on 3.1.0 and 3.1.1
---
 pkgs/development/python-modules/Markups/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/Markups/default.nix b/pkgs/development/python-modules/Markups/default.nix
index 012f31c266b2..a3173b45c23e 100644
--- a/pkgs/development/python-modules/Markups/default.nix
+++ b/pkgs/development/python-modules/Markups/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "Markups";
-  version = "3.1.1";
+  version = "3.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e309d79dde0935576ce1def6752f2127a12e2c2ea2ae8b0c69f99ff8bc12181d";
+    sha256 = "0fcd9yh8j3r6xn4mclzwb73a12c0d6l1lw2f0ii4asnavxc9988y";
   };
 
   checkInputs = [ markdown docutils pygments ];
