From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ruff-lsp: 0.0.34 -> 0.0.35
Date: Wed, 21 Jun 2023 14:15:32 +0000
Message-ID: <238998.patch.e1c27db34cd7@nixpkgs.nixlore.dev>
In-Reply-To: <238998@nixpkgs.nixlore.dev>
References: <238998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238998/commits/e1c27db34cd752364505ef86b85c787a2c3d89ea
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.35
---
 pkgs/development/python-modules/ruff-lsp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
index 7d0d3fcbd5ce..8d885ab98a2b 100644
--- a/pkgs/development/python-modules/ruff-lsp/default.nix
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "ruff-lsp";
-  version = "0.0.34";
+  version = "0.0.35";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version;
     pname = "ruff_lsp";
-    hash = "sha256-8zbKP9Taeh9O5ptJoRYDtVm0QSeMtTA7ppEpjXcoDCY=";
+    hash = "sha256-qRNpswpQitvVczFBKsUFlew+W1uEjtkbWnmwBRUHq0w=";
   };
 
   postPatch = ''
