From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Move setuptools_scm to nativeBuildInputs
Date: Fri, 22 May 2020 16:09:43 +0000
Message-ID: <88613.patch.84311da1a3db@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/84311da1a3db421e328b10e85b27449b67fbc367
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 75f8d22b7343..2712cf0a5083 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     setuptools_scm
   ];
 
