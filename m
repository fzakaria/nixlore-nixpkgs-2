From: "Konstantin Alekseev" <mail@kalekseev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ruff-lsp: 0.0.24 -> 0.0.27
Date: Mon, 15 May 2023 04:10:52 +0000
Message-ID: <231968.patch.80c0a5deb914@nixpkgs.nixlore.dev>
In-Reply-To: <231968@nixpkgs.nixlore.dev>
References: <231968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231968/commits/80c0a5deb91480495f839ba1845931f38a01c417
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruff-lsp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
index 7ef48b86fa0b..39deed3b0161 100644
--- a/pkgs/development/python-modules/ruff-lsp/default.nix
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "ruff-lsp";
-  version = "0.0.24";
+  version = "0.0.27";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version;
     pname = "ruff_lsp";
-    sha256 = "sha256-1he/GYk8O9LqPXH3mu7eGWuRygiDG1OnJ+JNT2Pynzo=";
+    hash = "sha256-Mp5PX87UFUADl/INxZptTsHUBxNpaSRqdsPgRNnLCaQ=";
   };
 
   postPatch = ''
