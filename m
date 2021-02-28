From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pytest-httpx: 0.10.1 -> 0.11.0
Date: Sun, 28 Feb 2021 23:15:15 +0000
Message-ID: <114703.patch.7bbebc5d6a1f@nixpkgs.nixlore.dev>
In-Reply-To: <114703@nixpkgs.nixlore.dev>
References: <114703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114703/commits/7bbebc5d6a1f446ed66d039fe7fe6cd6789ae2b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-httpx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-httpx/default.nix b/pkgs/development/python-modules/pytest-httpx/default.nix
index d3b6654931be..c74afe7416de 100644
--- a/pkgs/development/python-modules/pytest-httpx/default.nix
+++ b/pkgs/development/python-modules/pytest-httpx/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "pytest-httpx";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchPypi {
     inherit version;
     pname = "pytest_httpx";
     extension = "tar.gz";
-    sha256 = "13ld6nnsc3f7i4zl4qm1jh358z0awr6xfk05azwgngmjb7jmcz0a";
+    sha256 = "sha256-koyrYudZfWRYeK4nP9SLGvEd0xlf017FyZ2FN8CV0Ys=";
   };
 
   propagatedBuildInputs = [ httpx pytest ];
