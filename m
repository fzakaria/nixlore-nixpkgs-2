From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.installer: 0.6.0 -> 0.7.0
Date: Tue, 21 Mar 2023 06:41:12 +0000
Message-ID: <222304.patch.fae66ed86c45@nixpkgs.nixlore.dev>
In-Reply-To: <222304@nixpkgs.nixlore.dev>
References: <222304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222304/commits/fae66ed86c453c875329b097c1e16a7c617551bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pradyunsg/installer/compare/0.6.0...0.7.0

Changelog: https://github.com/pypa/installer/blob/0.7.0/docs/changelog.md
---
 pkgs/development/python-modules/installer/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index b52e6c7283e1..9d3c8185322a 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "installer";
-  version = "0.6.0";
+  version = "0.7.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pradyunsg";
     repo = pname;
     rev = version;
-    hash = "sha256-IXznSrc/4LopgZDGFSC6cAOCbts+siKpdl5SvN1FFvA=";
+    hash = "sha256-thHghU+1Alpay5r9Dc3v7ATRFfYKV8l9qR0nbGOOX/A=";
   };
 
   nativeBuildInputs = [ flit-core ];
@@ -27,8 +27,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/pypa/installer/blob/${src.rev}/docs/changelog.md";
     homepage = "https://github.com/pradyunsg/installer";
-    description = "A low-level library for installing a Python package from a wheel distribution.";
+    description = "A low-level library for installing a Python package from a wheel distribution";
     license = licenses.mit;
     maintainers = with maintainers; [ cpcloud fridh ];
   };
