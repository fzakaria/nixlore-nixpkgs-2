From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.opower: 0.0.26 -> 0.0.29 (#249818)
Date: Fri, 18 Aug 2023 19:53:53 +0000
Message-ID: <250022.patch.4a6d43743827@nixpkgs.nixlore.dev>
In-Reply-To: <250022@nixpkgs.nixlore.dev>
References: <250022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250022/commits/4a6d4374382782d519f6d25c969ae7f2fda7d1d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/refs/tags/v0.0.26...v0.0.29
Changelog: https://github.com/tronikos/opower/releases/tag/v0.0.29

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/development/python-modules/opower/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 226c506300f8..89f8fcf30208 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "opower";
-  version = "0.0.26";
+  version = "0.0.29";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     rev = "refs/tags/v${version}";
-    hash = "sha256-W2lzMyu9N1ZLLaxoI8JLthtF7Zj3si1/mEVn5NrAlfU=";
+    hash = "sha256-UvpBTCccJgJmseIn3eZdq6M+wF+Nm/aRxGHmMiMZy6w=";
   };
 
   pythonRemoveDeps = [
