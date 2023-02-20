From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyairnow: 1.2.0 -> 1.2.1
Date: Mon, 20 Feb 2023 22:04:04 +0000
Message-ID: <217374.patch.ba6399f333ad@nixpkgs.nixlore.dev>
In-Reply-To: <217374@nixpkgs.nixlore.dev>
References: <217374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217374/commits/ba6399f333ad2112cfe0ec6643daf9e17862800b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asymworks/pyairnow/compare/refs/tags/v1.2.0...v1.2.1

Changelog: https://github.com/asymworks/pyairnow/blob/v1.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyairnow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyairnow/default.nix b/pkgs/development/python-modules/pyairnow/default.nix
index 7d73a8beedf3..3d8779c411e1 100644
--- a/pkgs/development/python-modules/pyairnow/default.nix
+++ b/pkgs/development/python-modules/pyairnow/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pyairnow";
-  version = "1.2.0";
+  version = "1.2.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "asymworks";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-5i/O+u6BTqx0TajprAhnAa1ao3EzbBeBeKsczW05WRk=";
+    sha256 = "sha256-aab+3xrEiCjysa+DzXWelQwz8V2tr74y8v0NpDZiuTk=";
   };
 
   nativeBuildInputs = [
