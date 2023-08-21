From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.basemap: 1.3.7 -> 1.3.8
Date: Mon, 21 Aug 2023 15:14:29 +0000
Message-ID: <250561.patch.bc3e4d76c8f2@nixpkgs.nixlore.dev>
In-Reply-To: <250561@nixpkgs.nixlore.dev>
References: <250561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250561/commits/bc3e4d76c8f23123cdc25a91244543ef8866a995
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matplotlib/basemap/compare/refs/tags/v1.3.7...v1.3.8
---
 pkgs/development/python-modules/basemap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/basemap/default.nix b/pkgs/development/python-modules/basemap/default.nix
index 578fd84db77c1..9c5ea550abb1e 100644
--- a/pkgs/development/python-modules/basemap/default.nix
+++ b/pkgs/development/python-modules/basemap/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "basemap";
-  version = "1.3.7";
+  version = "1.3.8";
 
   src = fetchFromGitHub {
     owner = "matplotlib";
     repo = "basemap";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oWKCUARTMCiXDp4SCOOrOUQLUDU4DIzwsmUXCXoDvx0=";
+    hash = "sha256-QH/pC1WIa0XQaDbAhYwKbCeCyxUprJbNyRfguiLjlHI=";
   };
 
   sourceRoot = "${src.name}/packages/basemap";
