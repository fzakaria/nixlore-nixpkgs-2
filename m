From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.dvc-ssh: 2.21.0 -> 2.22.1
Date: Fri, 05 May 2023 08:52:15 +0000
Message-ID: <230066.patch.f0520ce51dd8@nixpkgs.nixlore.dev>
In-Reply-To: <230066@nixpkgs.nixlore.dev>
References: <230066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230066/commits/f0520ce51dd8bd06a243c46eb93cb2eed67e19e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/dvc-ssh/releases/tag/2.22.1
---
 pkgs/development/python-modules/dvc-ssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-ssh/default.nix b/pkgs/development/python-modules/dvc-ssh/default.nix
index 2e21c4e8697c..18391eef75cd 100644
--- a/pkgs/development/python-modules/dvc-ssh/default.nix
+++ b/pkgs/development/python-modules/dvc-ssh/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "dvc-ssh";
-  version = "2.21.0";
+  version = "2.22.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-iew/+/Ww6Uvz6Ctvswd8l5YFa3zihYxo1jvTe0ZTW9M=";
+    hash = "sha256-WHFfq0Cw17AWgmUlkZUOO6t6XcPYjLHUz4s0wcVYklc=";
   };
 
   # Prevent circular dependency
