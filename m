From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyunifiprotect: 3.9.0 -> 3.9.1
Date: Tue, 07 Jun 2022 15:12:39 +0000
Message-ID: <176725.patch.f68dd75e0b99@nixpkgs.nixlore.dev>
In-Reply-To: <176725@nixpkgs.nixlore.dev>
References: <176725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176725/commits/f68dd75e0b99cf4d4f264758fec900323fd01719
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyunifiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index 4a29df6e53b8..2e1062c838e3 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "pyunifiprotect";
-  version = "3.9.0";
+  version = "3.9.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "briis";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-wURr0R2pcYbvLEcfzUCBFC+HytJV04sbxfXoU4vRTe8=";
+    hash = "sha256-rnc44WTX17C83R4IufRmnwIQVQBZ9GoPkAmww+7asGo=";
   };
 
   propagatedBuildInputs = [
