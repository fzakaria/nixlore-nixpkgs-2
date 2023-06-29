From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.fipy: fix format
Date: Thu, 29 Jun 2023 18:32:38 +0000
Message-ID: <240581.patch.0ceccf01c7cd@nixpkgs.nixlore.dev>
In-Reply-To: <240581@nixpkgs.nixlore.dev>
References: <240581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240581/commits/0ceccf01c7cd4b6f0acf3b2b9019bcfb1f54d9ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
index 34394f6679ea..ea2d7f3cd362 100644
--- a/pkgs/development/python-modules/fipy/default.nix
+++ b/pkgs/development/python-modules/fipy/default.nix
@@ -19,7 +19,7 @@
 buildPythonPackage rec {
   pname = "fipy";
   version = "3.4.4";
-  format = "pyproject";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
