From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pysnooz: 0.8.6 -> 0.9.0
Date: Sun, 10 Sep 2023 12:31:29 +0000
Message-ID: <254399.patch.314f3a877bb0@nixpkgs.nixlore.dev>
In-Reply-To: <254399@nixpkgs.nixlore.dev>
References: <254399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254399/commits/314f3a877bb03c0b973fb6f37e85407de21f618b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AustinBrunkhorst/pysnooz/compare/refs/tags/v0.8.6...v0.9.0

Changelog: https://github.com/AustinBrunkhorst/pysnooz/blob/v0.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index dd8d6ea4fcde..ac60ce217354 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pysnooz";
-  version = "0.8.6";
+  version = "0.9.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "AustinBrunkhorst";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-hJwIObiuFEAVhgZXYB9VCeAlewBBnk0oMkP83MUCpyU=";
+    hash = "sha256-u0hxmBv24Djav1ICVzUr7UU4q6C3jwBlIBa4vm4gJlw=";
   };
 
   postPatch = ''
