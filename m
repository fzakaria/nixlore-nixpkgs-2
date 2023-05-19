From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spdx-tools: 0.7.0 -> 0.7.1
Date: Fri, 19 May 2023 08:27:59 +0000
Message-ID: <232784.patch.b17b64f193a7@nixpkgs.nixlore.dev>
In-Reply-To: <232784@nixpkgs.nixlore.dev>
References: <232784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232784/commits/b17b64f193a7d7ac42db003e66393cd8feb858e9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx-tools/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spdx-tools/default.nix b/pkgs/development/python-modules/spdx-tools/default.nix
index 08897adcc1de..72ddbef10b76 100644
--- a/pkgs/development/python-modules/spdx-tools/default.nix
+++ b/pkgs/development/python-modules/spdx-tools/default.nix
@@ -8,18 +8,19 @@
 , xmltodict
 , pytestCheckHook
 , pythonOlder
+, uritools
 }:
 
 buildPythonPackage rec {
   pname = "spdx-tools";
-  version = "0.7.0";
+  version = "0.7.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QqKMKBedWOFYF1av9IgQuyJ6b5mNhhMpIZVJdEDcAK8=";
+    hash = "sha256-l15tu6iPEFqKyyKr9T/pDw6dVjWiubH+SHeB6WliOxc=";
   };
 
   propagatedBuildInputs = [
@@ -27,6 +28,7 @@ buildPythonPackage rec {
     ply
     pyyaml
     rdflib
+    uritools
     xmltodict
   ];
 
