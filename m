From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sqlfluff: 1.4.4 -> 1.4.5
Date: Tue, 20 Dec 2022 15:28:01 +0000
Message-ID: <207014.patch.9a3648d6c1ff@nixpkgs.nixlore.dev>
In-Reply-To: <207014@nixpkgs.nixlore.dev>
References: <207014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207014/commits/9a3648d6c1ff1ad42af21343327da18a83728b43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sqlfluff/sqlfluff/compare/refs/tags/1.4.4...1.4.5

Changelog: https://github.com/sqlfluff/sqlfluff/blob/1.4.5/CHANGELOG.md
---
 pkgs/development/tools/database/sqlfluff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/sqlfluff/default.nix b/pkgs/development/tools/database/sqlfluff/default.nix
index b4043c513d5b..b93b1ab763cc 100644
--- a/pkgs/development/tools/database/sqlfluff/default.nix
+++ b/pkgs/development/tools/database/sqlfluff/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sqlfluff";
-  version = "1.4.4";
+  version = "1.4.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-qB7QReQQRzpOCZFZbgIQ6tQe2FNX6BqXWEA4F+FnKTc=";
+    hash = "sha256-Kc0doBR2iOy54arxOYXH5eHlcM7pXFVUqedopsZH8rE=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
