From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.json-tricks: 3.15.5 -> 3.17.2
Date: Wed, 16 Aug 2023 21:21:45 +0000
Message-ID: <249626.patch.681b500b6faa@nixpkgs.nixlore.dev>
In-Reply-To: <249626@nixpkgs.nixlore.dev>
References: <249626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249626/commits/681b500b6faaccf5a0b685ce226295d89bafbd6a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mverleg/pyjson_tricks/compare/v3.15.5...v3.17.2
---
 pkgs/development/python-modules/json-tricks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-tricks/default.nix b/pkgs/development/python-modules/json-tricks/default.nix
index 65ed7e7220fe..a9fd6f24aa2d 100644
--- a/pkgs/development/python-modules/json-tricks/default.nix
+++ b/pkgs/development/python-modules/json-tricks/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "json-tricks";
-  version = "3.15.5";
+  version = "3.17.2";
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "mverleg";
     repo = "pyjson_tricks";
     rev = "v${version}";
-    sha256 = "wdpqCqMO0EzKyqE4ishL3CTsSw3sZPGvJ0HEktKFgZU=";
+    sha256 = "sha256-7AT4h+f3FDTITfVZyLTimZlDGuAxKwe0kFYBEFGv51s=";
   };
 
   nativeCheckInputs = [ numpy pandas pytz pytestCheckHook ];
