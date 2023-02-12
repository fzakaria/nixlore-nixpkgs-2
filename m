From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pefile: 2022.5.30 -> 2023.2.7
Date: Sun, 12 Feb 2023 12:05:29 +0000
Message-ID: <215970.patch.989dfc7c2eef@nixpkgs.nixlore.dev>
In-Reply-To: <215970@nixpkgs.nixlore.dev>
References: <215970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215970/commits/989dfc7c2eef1c5e962dba4345fe2938e42e1d58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erocarrera/pefile/compare/refs/tags/v2022.5.30...v2023.2.7

Changelog: https://github.com/erocarrera/pefile/releases/tag/v2023.2.7
---
 pkgs/development/python-modules/pefile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pefile/default.nix b/pkgs/development/python-modules/pefile/default.nix
index ee5504404b4a..55bd8c0cc07d 100644
--- a/pkgs/development/python-modules/pefile/default.nix
+++ b/pkgs/development/python-modules/pefile/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pefile";
-  version = "2022.5.30";
+  version = "2023.2.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "erocarrera";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Cv20hJsErHFSuS5Q1kqLNp4DAsPXv/eFhaU9oYECSeI=";
+    hash = "sha256-lD8GpNl+cVNYTZUKFRF1/2kDwEbn/ekRBNBTYuFmFW0=";
   };
 
   nativeBuildInputs = [
