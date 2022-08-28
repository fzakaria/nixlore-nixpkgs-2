From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.jupyterlab-widgets: 2.0.0b1 -> 3.0.2
Date: Sun, 28 Aug 2022 13:51:44 +0000
Message-ID: <188637.patch.5c379b04c8bf@nixpkgs.nixlore.dev>
In-Reply-To: <188637@nixpkgs.nixlore.dev>
References: <188637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188637/commits/5c379b04c8bfd313498ee5784cebf2c8430a29c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jupyterlab-widgets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-widgets/default.nix b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
index 26794fbc77b5..3bd8c9d1cad6 100644
--- a/pkgs/development/python-modules/jupyterlab-widgets/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
@@ -4,12 +4,12 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab-widgets";
-  version = "2.0.0b1";
+  version = "3.0.2";
 
   src = fetchPypi {
     pname = "jupyterlab_widgets";
     inherit version;
-    sha256 = "1xinfk3bhqmfp9ygfpi8b87h4ky8dv3sdr96035psx1jjgyyw8bi";
+    hash = "sha256-R6tUzRZaoMs7zvEjLXdHFYDNLDa74hU/xbox4mrYcyA=";
   };
 
   nativeBuildInputs = [
