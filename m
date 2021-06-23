From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pyscf: formatting and removing python3 attribute
Date: Wed, 23 Jun 2021 10:27:06 +0000
Message-ID: <127880.patch.9947492f5e9f@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880/commits/9947492f5e9f96d9f2ac80b4579db2a5237bec0b
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyscf: adding comment regarding tests


pyscf: enable test for test with ofBorg


pyscf: quote url


pyscf: keep tests turned on and remove comment
---
 pkgs/development/python-modules/pyscf/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 8676ee8e88dd..9100bb8d96ee 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -1,5 +1,5 @@
-{ buildPythonPackage, lib, fetchFromGitHub, libcint, libxc, xcfun, blas,
-  numpy, scipy, h5py, python3
+{ buildPythonPackage, lib, fetchFromGitHub, libcint, libxc, xcfun, blas
+, numpy, scipy, h5py
 } :
 
 buildPythonPackage rec {
@@ -24,7 +24,6 @@ buildPythonPackage rec {
     numpy
     scipy
     h5py
-    python3
   ];
 
   PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
