From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zarr: 2.9.4 -> 2.10.0
Date: Mon, 20 Sep 2021 06:54:38 +0000
Message-ID: <138608.patch.494f85da59c5@nixpkgs.nixlore.dev>
In-Reply-To: <138608@nixpkgs.nixlore.dev>
References: <138608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138608/commits/494f85da59c55d5c31a1e0643c33728466bb2864
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index a26fa1dfef3c..04b5f0b3d563 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "zarr";
-  version = "2.9.4";
+  version = "2.10.0";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5544c47bc2a35f8e8af58bee92378518018b484ba550e997759d18f40fa75719";
+    sha256 = "sha256-jKjlBcrbT3+XqrTkGTuzArYzi/VFk8mP51gb9XTthkw=";
   };
 
   nativeBuildInputs = [
