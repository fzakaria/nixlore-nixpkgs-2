From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.h5netcdf: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:02 +0000
Message-ID: <257527.patch.b28ca958b34f@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/b28ca958b34f00d14f07661796578f58c9606d66
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5netcdf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 680e94028c09..b2bc4324e629 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , fetchpatch
 , h5py
+, packaging
 , pytestCheckHook
 , netcdf4
 , pythonOlder
@@ -29,6 +30,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     h5py
+    packaging
   ];
 
   nativeCheckInputs = [
