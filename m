From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.expecttest: 0.1.3 -> 0.1.4
Date: Tue, 20 Dec 2022 14:28:41 +0000
Message-ID: <207008.patch.47cc4cbba49a@nixpkgs.nixlore.dev>
In-Reply-To: <207008@nixpkgs.nixlore.dev>
References: <207008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207008/commits/47cc4cbba49acadd4892ec2c12ee88b3d044c592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ezyang/expecttest/compare/v0.1.3...v0.1.4
---
 pkgs/development/python-modules/expecttest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
index 6892a7bcb63a..82128d8b0b02 100644
--- a/pkgs/development/python-modules/expecttest/default.nix
+++ b/pkgs/development/python-modules/expecttest/default.nix
@@ -8,17 +8,17 @@
 
 buildPythonPackage rec {
   pname = "expecttest";
-  version = "0.1.3";
+  version = "0.1.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ezyang";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-5CnpVFSbf3FcAa06Y7atG8sxu8uevpfrliB2HuVcrx0=";
+    hash = "sha256-BFM0jFWXfH72n9XuFtU9URW8LWGPVJncXniBV5547W4=";
   };
 
-  buildInputs = [ poetry-core ];
+  nativeBuildInputs = [ poetry-core ];
 
   checkInputs = [ hypothesis pytestCheckHook ];
 
