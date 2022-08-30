From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jupyterlab-git: 0.39.2 -> 0.40.1
Date: Tue, 30 Aug 2022 19:43:27 +0000
Message-ID: <189009.patch.8123576102db@nixpkgs.nixlore.dev>
In-Reply-To: <189009@nixpkgs.nixlore.dev>
References: <189009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189009/commits/8123576102dbc48227ca3e09483b3ec29b930768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlab-git/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-git/default.nix b/pkgs/development/python-modules/jupyterlab-git/default.nix
index b8914a2a45a0..920fb53e3a40 100644
--- a/pkgs/development/python-modules/jupyterlab-git/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-git/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab-git";
-  version = "0.39.2";
+  version = "0.40.1";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "jupyterlab_git";
     inherit version;
-    sha256 = "sha256-+wzKAK5jdrlPjtVDgp7QqOyXaBDzzkRJI+6hcbOcnpo=";
+    sha256 = "sha256-ONtLgTgh2bscjM4o1MlCgnI6mXfeHRhDc4Pj4g/j6eE=";
   };
 
   nativeBuildInputs = [
