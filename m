From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 12 Feb 2021 12:18:13 +0000
Message-ID: <112895.patch.09a4c9ff8860@nixpkgs.nixlore.dev>
In-Reply-To: <112895@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895/commits/09a4c9ff8860fb00c114896f94952fd7c49a1db7
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lice/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
index 63f3bfd33adc..4cb3f794fd48 100644
--- a/pkgs/tools/misc/lice/default.nix
+++ b/pkgs/tools/misc/lice/default.nix
@@ -1,7 +1,6 @@
 { lib, buildPythonPackage, fetchPypi , setuptools, pytestCheckHook }:
 
 buildPythonPackage rec {
-
   pname = "lice";
   version = "0.6";
 
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ setuptools ];
 
   checkInputs = [ pytestCheckHook ];
-
-
   meta = with lib; {
     description = "Print license based on selection and user options";
     homepage = "https://github.com/licenses/lice";
