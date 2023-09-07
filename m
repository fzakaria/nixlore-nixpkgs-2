From: "Adriano Barbosa" <barbosa.aob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesscpy 0.13.0 -> 0.15.1
Date: Thu, 07 Sep 2023 12:06:57 +0000
Message-ID: <253844.patch.0bffb7f9c995@nixpkgs.nixlore.dev>
In-Reply-To: <253844@nixpkgs.nixlore.dev>
References: <253844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253844/commits/0bffb7f9c995f5a771e4a794017d594e966c248d
X-GitHub-Login: barbosaaob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lesscpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/lesscpy/default.nix b/pkgs/development/compilers/lesscpy/default.nix
index f30b392b7459..d85b36da8918 100644
--- a/pkgs/development/compilers/lesscpy/default.nix
+++ b/pkgs/development/compilers/lesscpy/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname   = "lesscpy";
-  version = "0.13.0";
+  version = "0.15.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bbjag13kawnjdn7q4flfrkd0a21rgn9ycfqsgfdmg658jsx1ipk";
+    sha256 = "sha256-EEXRepj2iGRsp1jf8lTm6cA3RWSOBRoIGwOVw7d8gkw=";
   };
 
   checkInputs = with python3Packages; [ pytestCheckHook ];
