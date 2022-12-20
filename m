From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sqlfluff: 1.4.3 -> 1.4.4
Date: Tue, 20 Dec 2022 15:28:00 +0000
Message-ID: <207014.patch.c6b869b45b41@nixpkgs.nixlore.dev>
In-Reply-To: <207014@nixpkgs.nixlore.dev>
References: <207014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207014/commits/c6b869b45b41f2683e282d24a0f6f1cdef9b066d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sqlfluff/sqlfluff/compare/refs/tags/1.4.3...1.4.4

Changelog: https://github.com/sqlfluff/sqlfluff/blob/1.4.4/CHANGELOG.md
---
 pkgs/development/tools/database/sqlfluff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/sqlfluff/default.nix b/pkgs/development/tools/database/sqlfluff/default.nix
index aa3c6f9464ef..b4043c513d5b 100644
--- a/pkgs/development/tools/database/sqlfluff/default.nix
+++ b/pkgs/development/tools/database/sqlfluff/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sqlfluff";
-  version = "1.4.3";
+  version = "1.4.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-B6bQDB69967PjT0l5+bH9XjjSQ0WMzCZU/ipbDsfbUU=";
+    hash = "sha256-qB7QReQQRzpOCZFZbgIQ6tQe2FNX6BqXWEA4F+FnKTc=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
