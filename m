From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.isort:_5.11.4_=E2=86=92_5.12.0?=
Date: Sat, 11 Feb 2023 19:12:25 +0000
Message-ID: <215863.patch.a88d103bfcf5@nixpkgs.nixlore.dev>
In-Reply-To: <215863@nixpkgs.nixlore.dev>
References: <215863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215863/commits/a88d103bfcf52561b74ee8d23647ef6886664df1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index d51e41448548..1b0ec627d3c7 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "isort";
-  version = "5.11.4";
+  version = "5.12.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "isort";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-1x0rhQOr6pPFuHtbYSCR10tXeDTGwf47ek49wBmJP+I=";
+    sha256 = "sha256-8ija4xWWZuYkElXLdziV7ulN8dubIsChcZQ5dx9hfO0=";
   };
 
   nativeBuildInputs = [
