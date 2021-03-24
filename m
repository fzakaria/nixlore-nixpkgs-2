From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.python-igraph: 0.8.3 -> 0.9.0
Date: Wed, 24 Mar 2021 19:10:04 +0000
Message-ID: <117506.patch.fa7de8feb8cf@nixpkgs.nixlore.dev>
In-Reply-To: <117506@nixpkgs.nixlore.dev>
References: <117506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117506/commits/fa7de8feb8cf2b18432eafe7e232e8d1e060b0c4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-igraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-igraph/default.nix b/pkgs/development/python-modules/python-igraph/default.nix
index 728d47b1f967..fea325f691f6 100644
--- a/pkgs/development/python-modules/python-igraph/default.nix
+++ b/pkgs/development/python-modules/python-igraph/default.nix
@@ -4,7 +4,7 @@
 
 buildPythonPackage rec {
   pname = "python-igraph";
-  version = "0.8.3";
+  version = "0.9.0";
   disabled = !isPy3k; # fails to build
 
   nativeBuildInputs = [ pkg-config ];
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e1f27622eddeb2bd5fdcbadb41ef048e884790bb050f9627c086dc609d0f1236";
+    sha256 = "7aa1d77fa02e27475eb4f14503f3cb342c3ed8990d9224640fd29c70797f2dd6";
   };
 
   # NB: We want to use our igraph, not vendored igraph, but even with
