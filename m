From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ztags: unstable-2023-08-03 -> unstable-2023-08-29
Date: Fri, 01 Sep 2023 20:27:13 +0000
Message-ID: <252839.patch.4d489605f07d@nixpkgs.nixlore.dev>
In-Reply-To: <252839@nixpkgs.nixlore.dev>
References: <252839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252839/commits/4d489605f07d58f33cf10eec25cda7f2bb9f7907
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gpanders/ztags/compare/6ef039047f6580772c5ff97e8770d919dc07a4fa...87dbc4ba7993fa1537ddce942c6ce4cf90ce0809
---
 pkgs/development/tools/misc/ztags/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/ztags/default.nix b/pkgs/development/tools/misc/ztags/default.nix
index 589e9c0062b23..5106ad68fcaa6 100644
--- a/pkgs/development/tools/misc/ztags/default.nix
+++ b/pkgs/development/tools/misc/ztags/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "ztags";
-  version = "unstable-2023-08-03";
+  version = "unstable-2023-08-29";
 
   src = fetchFromGitHub {
     owner = "gpanders";
     repo = "ztags";
-    rev = "6ef039047f6580772c5ff97e8770d919dc07a4fa";
-    hash = "sha256-WuDEHzNU3I4VPHEAkRdIUE5LPbQEKbUnITdFutGV58Y=";
+    rev = "87dbc4ba7993fa1537ddce942c6ce4cf90ce0809";
+    hash = "sha256-FZZZnTmz4mxhiRXs16A41fz0WYIg6oGM7xj2cECRkrM=";
   };
 
   nativeBuildInputs = [
