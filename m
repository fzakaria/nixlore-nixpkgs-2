From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.nbclient: 0.7.3 -> 0.7.4
Date: Tue, 29 Nov 2022 16:34:15 +0000
Message-ID: <203626.patch.2d6294d3f160@nixpkgs.nixlore.dev>
In-Reply-To: <203626@nixpkgs.nixlore.dev>
References: <203626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203626/commits/2d6294d3f160842ac223dd8bfb13c23af234ee36
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index 7e59587050b7..0811871b338d 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -21,7 +21,7 @@
 
 let nbclient = buildPythonPackage rec {
   pname = "nbclient";
-  version = "0.7.3";
+  version = "0.7.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ let nbclient = buildPythonPackage rec {
     owner = "jupyter";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-XUHbwDycxOhGLkVgerJQkUCZDjmpcBk5TcI4B2Hka2E=";
+    hash = "sha256-yUaKc2T3eFgUKABJgu2DkXKiywGv3tZbRJk8L3wF77Y=";
   };
 
   nativeBuildInputs = [
