From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.numba: enable
Date: Wed, 11 Oct 2023 16:25:22 +0000
Message-ID: <260478.patch.17191d2f5b3a@nixpkgs.nixlore.dev>
In-Reply-To: <260478@nixpkgs.nixlore.dev>
References: <260478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260478/commits/17191d2f5b3a8df3fb5c09fe21116eae55f533a5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.11 support was merged in https://github.com/numba/numba/pull/8822
---
 pkgs/development/python-modules/numba/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 874cbe2376d1..a12524d46d1e 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -32,7 +32,7 @@ in buildPythonPackage rec {
   version = "unstable-2023-08-11";
   pname = "numba";
   format = "setuptools";
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "numba";
