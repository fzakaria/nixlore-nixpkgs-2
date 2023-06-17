From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dacite: 1.8.0 -> 1.8.1
Date: Sat, 17 Jun 2023 11:32:37 +0000
Message-ID: <238244.patch.fdb8ff003481@nixpkgs.nixlore.dev>
In-Reply-To: <238244@nixpkgs.nixlore.dev>
References: <238244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238244/commits/fdb8ff00348156fc1c4125d28cb529119ff1957f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/konradhalas/dacite/compare/refs/tags/v1.8.0...v1.8.1

Changelog: https://github.com/konradhalas/dacite/blob/v1.8.1/CHANGELOG.md
---
 pkgs/development/python-modules/dacite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index a33a26d5224d..fca71b11a0e0 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "dacite";
-  version = "1.8.0";
+  version = "1.8.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "konradhalas";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-aQwQHFWaXwTaA6GQgDcWT6ivE9YtWtHCTOtxDi503+M=";
+    hash = "sha256-lvObQ+jyBH2s4GOwyDXEAYmG7ZGQN9WDqL8ftNItPCQ=";
   };
 
   postPatch = ''
