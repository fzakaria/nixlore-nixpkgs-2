From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-tado: 0.15.0 -> 0.16.0
Date: Thu, 29 Jun 2023 12:24:54 +0000
Message-ID: <240526.patch.e7d9e3aab243@nixpkgs.nixlore.dev>
In-Reply-To: <240526@nixpkgs.nixlore.dev>
References: <240526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240526/commits/e7d9e3aab24312876ddca03bb9b91260b59881a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wmalgadey/PyTado/compare/674dbc450170a380e76460c22d6ba943dfedb8e9...0.16.0
---
 pkgs/development/python-modules/python-tado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 4f4f62cea912..97e6215f1d9d 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "python-tado";
-  version = "0.15.0";
+  version = "0.16.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.5";
