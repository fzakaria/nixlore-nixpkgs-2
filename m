From: "Julien Debon" <julien.debon@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graph-cli: 0.1.18 -> 0.1.19
Date: Sun, 26 Feb 2023 23:59:06 +0000
Message-ID: <218533.patch.e5f20af132e2@nixpkgs.nixlore.dev>
In-Reply-To: <218533@nixpkgs.nixlore.dev>
References: <218533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218533/commits/e5f20af132e27f28fadff93d5535034d5e5348ed
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/graph-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/graph-cli/default.nix b/pkgs/tools/graphics/graph-cli/default.nix
index 96ed8e260da5..dc4093904104 100644
--- a/pkgs/tools/graphics/graph-cli/default.nix
+++ b/pkgs/tools/graphics/graph-cli/default.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "graph-cli";
-  version = "0.1.18";
+  version = "0.1.19";
 
   src = fetchPypi {
     inherit version;
     pname = "graph_cli";
-    sha256 = "sha256-0mxOc8RJ3GNgSbppLylIViqfYf6zwJ49pltnsyQUpSA=";
+    hash = "sha256-AOfUgeVgcTtuf5IuLYy1zFTBCjWZxu0OiZzUVXDIaSc=";
   };
 
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
