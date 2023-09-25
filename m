From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pydexcom: 0.3.1 -> 0.3.2
Date: Mon, 25 Sep 2023 08:13:24 +0000
Message-ID: <257222.patch.56cf06c90470@nixpkgs.nixlore.dev>
In-Reply-To: <257222@nixpkgs.nixlore.dev>
References: <257222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257222/commits/56cf06c90470766a511bc9e7dc6da04452f6350f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gagebenne/pydexcom/compare/refs/tags/0.3.1...0.3.2

Changelog: https://github.com/gagebenne/pydexcom/releases/tag/0.3.2
---
 pkgs/development/python-modules/pydexcom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydexcom/default.nix b/pkgs/development/python-modules/pydexcom/default.nix
index e7d3b30a9582..d01af7c1b016 100644
--- a/pkgs/development/python-modules/pydexcom/default.nix
+++ b/pkgs/development/python-modules/pydexcom/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pydexcom";
-  version = "0.3.1";
+  version = "0.3.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "gagebenne";
     repo = "pydexcom";
     rev = "refs/tags/${version}";
-    hash = "sha256-VZ8Y8W3oEQ3W8eubMbHLfQAXK8cL6+OTyBFwtEe0cBE=";
+    hash = "sha256-46+Ml73F6EUbMwRJB93FD+No/g65RJwnCnFzH4Pb5ek=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
