From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aliyun-python-sdk-dbfs: 2.0.0 -> 2.0.1
Date: Tue, 23 Aug 2022 06:41:49 +0000
Message-ID: <187967.patch.6eaa3ad9b9f5@nixpkgs.nixlore.dev>
In-Reply-To: <187967@nixpkgs.nixlore.dev>
References: <187967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187967/commits/6eaa3ad9b9f5f41bd68323133e338a700324c644
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aliyun-python-sdk-dbfs/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
index 2663fef3c786..89e36f122af0 100644
--- a/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
+++ b/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "aliyun-python-sdk-dbfs";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NdhmJnuGLy96HsJCKoHWdBdqGa7bdWRVUJOPPSEs6FQ=";
+    hash = "sha256-6MFU1F1j1GSe17UeBg567GCptuc7QMPkpnRYa/f23qY=";
   };
 
   propagatedBuildInputs = [
