From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flatdict: 4.0.0 -> 4.0.1
Date: Thu, 28 Apr 2022 22:25:34 +0000
Message-ID: <170822.patch.ee0f08a4c944@nixpkgs.nixlore.dev>
In-Reply-To: <170822@nixpkgs.nixlore.dev>
References: <170822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170822/commits/ee0f08a4c944dec4ccd52b0412e1358017fbb713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flatdict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flatdict/default.nix b/pkgs/development/python-modules/flatdict/default.nix
index 186118d30100..bed9647af844 100644
--- a/pkgs/development/python-modules/flatdict/default.nix
+++ b/pkgs/development/python-modules/flatdict/default.nix
@@ -5,13 +5,13 @@
 
 buildPythonPackage rec {
   pname = "flatdict";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "gmr";
     repo = pname;
     rev = version;
-    hash = "sha256-qH4MMDSXf92BPavnRdCka6lRoWZg+2KnHpHA8kt5JaM=";
+    hash = "sha256-CWsTiCNdIKSQtjpQC07lhZoU1hXT/MGpXdj649x2GlU=";
   };
 
   pythonImportsCheck = [
