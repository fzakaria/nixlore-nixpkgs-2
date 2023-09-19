From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tubeup: 2023.8.19 -> 2023.9.18
Date: Tue, 19 Sep 2023 16:01:44 +0000
Message-ID: <256146.patch.9b2b09037a8a@nixpkgs.nixlore.dev>
In-Reply-To: <256146@nixpkgs.nixlore.dev>
References: <256146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256146/commits/9b2b09037a8af656bd4e9f46d97beca51ce0250d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bibanon/tubeup/releases/tag/2023.9.18
---
 pkgs/development/python-modules/tubeup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
index a264c4b2f93a..fe22c2387183 100644
--- a/pkgs/development/python-modules/tubeup/default.nix
+++ b/pkgs/development/python-modules/tubeup/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "tubeup";
-  version = "2023.8.19";
-  format = "setuptools";
+  version = "2023.9.18";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-0atpOUJIfXgw/5fi5w2ciAFDMgWmVH4U8d84zwLCRXk=";
+    sha256 = "sha256-0BeDqoFWcdkYfZVKCbZvq/sx8nBlit4EqfpVDop4mrQ=";
   };
 
   nativeBuildInputs = [
