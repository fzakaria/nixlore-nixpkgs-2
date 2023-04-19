From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyxattr: 0.8.0 -> 0.8.1
Date: Wed, 19 Apr 2023 20:10:16 +0000
Message-ID: <227128.patch.f311f47d63e2@nixpkgs.nixlore.dev>
In-Reply-To: <227128@nixpkgs.nixlore.dev>
References: <227128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227128/commits/f311f47d63e23b683f819d516cfd12b4d874061a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxattr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 0fe64d2bf901..7e1676dafa63 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
     pname = "pyxattr";
-    version = "0.8.0";
+    version = "0.8.1";
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-e/QM7FrpPdZWEocX29Joz8Ozso2VU214hndslPomeFU=";
+      hash = "sha256-SMV47PjqC9Q1GxdSRw4wGpCjdhx8IfAPlT3PbW+m7lo=";
     };
 
     # IOError: [Errno 95] Operation not supported (expected)
