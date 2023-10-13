From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aiovodafone: 0.3.1 -> 0.3.2
Date: Fri, 13 Oct 2023 06:54:01 +0000
Message-ID: <260829.patch.a0c7d4ed5c02@nixpkgs.nixlore.dev>
In-Reply-To: <260829@nixpkgs.nixlore.dev>
References: <260829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260829/commits/a0c7d4ed5c02cfddf2ee201c7a4e58a086c60c05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aiovodafone/compare/refs/tags/v0.3.1...v0.3.2

Changelog: https://github.com/chemelli74/aiovodafone/blob/0.3.2/CHANGELOG.md
---
 pkgs/development/python-modules/aiovodafone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index ac9b87fb4eda..0b8c1d93a6ae 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aiovodafone";
-  version = "0.3.1";
+  version = "0.3.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "chemelli74";
     repo = "aiovodafone";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Zitssjoe88T7gphfAQXyv2el7jbMLKTnr1GSe5LTWnI=";
+    hash = "sha256-LISH+N8WfjWJpTJMjLLI9XOy5GjtRyqur4QRB5rZpCE=";
   };
 
   postPatch = ''
