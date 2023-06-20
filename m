From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ruff-lsp: 0.0.32 -> 0.0.34
Date: Tue, 20 Jun 2023 19:50:37 +0000
Message-ID: <238813.patch.b17fa9b7e7eb@nixpkgs.nixlore.dev>
In-Reply-To: <238813@nixpkgs.nixlore.dev>
References: <238813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238813/commits/b17fa9b7e7eb935e0d30d62aefcb7d343efff6be
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also adds figsoda as a maintainer

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.34
---
 pkgs/development/python-modules/ruff-lsp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
index b30df5bc38a1..7d0d3fcbd5ce 100644
--- a/pkgs/development/python-modules/ruff-lsp/default.nix
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "ruff-lsp";
-  version = "0.0.32";
+  version = "0.0.34";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version;
     pname = "ruff_lsp";
-    hash = "sha256-n69Ibm+SFpjEkwPoYAJxVmmgtrRhzWh0PLfRe+iLxdo=";
+    hash = "sha256-8zbKP9Taeh9O5ptJoRYDtVm0QSeMtTA7ppEpjXcoDCY=";
   };
 
   postPatch = ''
@@ -60,6 +60,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/astral-sh/ruff-lsp";
     changelog = "https://github.com/astral-sh/ruff-lsp/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ kalekseev ];
+    maintainers = with maintainers; [ figsoda kalekseev ];
   };
 }
