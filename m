From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.inform: 1.27 -> 1.28
Date: Mon, 01 May 2023 20:11:19 +0000
Message-ID: <229357.patch.e07db3e37952@nixpkgs.nixlore.dev>
In-Reply-To: <229357@nixpkgs.nixlore.dev>
References: <229357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229357/commits/e07db3e3795205a024905685450630a27315c08d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KenKundert/inform/compare/refs/tags/v1.27...v1.28
---
 pkgs/development/python-modules/inform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
index 7dd4a5675cd7..69da3bcf02b3 100644
--- a/pkgs/development/python-modules/inform/default.nix
+++ b/pkgs/development/python-modules/inform/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "inform";
-  version = "1.27";
+  version = "1.28";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "inform";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SvE+UAGpUomUBHlH4aYZ1BYmLp3BherRjosKsIaOA/s=";
+    hash = "sha256-RA8/or3HTS/rQmG4A/Eg5j24YElaTEpnHa1yksARVMQ=";
   };
 
   nativeBuildInputs = [
