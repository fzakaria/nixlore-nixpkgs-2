From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.jsonschema: use pyproject format
Date: Sun, 23 Jan 2022 03:16:10 +0000
Message-ID: <156254.patch.ca0720cb16a4@nixpkgs.nixlore.dev>
In-Reply-To: <156254@nixpkgs.nixlore.dev>
References: <156254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156254/commits/ca0720cb16a4409f467b645457653a46a65587d7
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index d7a1bd0e06ff..a01bfb6806ef 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -14,6 +14,7 @@
 buildPythonPackage rec {
   pname = "jsonschema";
   version = "4.4.0";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
