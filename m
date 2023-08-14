From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flare-floss: 2.2.0 -> 2.3.0
Date: Mon, 14 Aug 2023 20:54:56 +0000
Message-ID: <249201.patch.0f01294e398a@nixpkgs.nixlore.dev>
In-Reply-To: <249201@nixpkgs.nixlore.dev>
References: <249201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249201/commits/0f01294e398a07bebb5f23d2c28896d1a36fcacb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mandiant/flare-floss/compare/refs/tags/v2.2.0...v2.3.0

Changelog: https://github.com/mandiant/flare-floss/releases/tag/v2.3.0
---
 pkgs/tools/security/flare-floss/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
index 283c761680b1..6bebc2f07716 100644
--- a/pkgs/tools/security/flare-floss/default.nix
+++ b/pkgs/tools/security/flare-floss/default.nix
@@ -27,7 +27,7 @@ let
 in
 py.pkgs.buildPythonPackage rec {
   pname = "flare-floss";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ py.pkgs.buildPythonPackage rec {
     repo = "flare-floss";
     rev = "refs/tags/v${version}";
     fetchSubmodules = true; # for tests
-    hash = "sha256-Oa0DMl7RKNfA00shcc4y1sNd2OiKCf0sA0EUC5gByBI=";
+    hash = "sha256-tOLnve5XBc3TtSgucPIddBHD0YJhsRpRduXsKrtJ/eQ=";
   };
 
   postPatch = ''
@@ -50,6 +50,7 @@ py.pkgs.buildPythonPackage rec {
     halo
     networkx
     pydantic
+    rich
     tabulate
     tqdm
     viv-utils
