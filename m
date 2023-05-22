From: "Victor Buttner" <victor@0x23.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: 15.0.0 -> 18.4.1
Date: Mon, 22 May 2023 20:11:21 +0000
Message-ID: <233482.patch.916f9bcaee1e@nixpkgs.nixlore.dev>
In-Reply-To: <233482@nixpkgs.nixlore.dev>
References: <233482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233482/commits/916f9bcaee1e9e101617d0bfe70b9fe1e5249017
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jpexs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
index 910ad795523d..c61246016a8b 100644
--- a/pkgs/development/tools/jpexs/default.nix
+++ b/pkgs/development/tools/jpexs/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "15.0.0";
+  version = "18.4.1";
 
   src = fetchzip {
-    url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";
-    sha256 = "1w8sh0dzln6mxcbibyw6r9f9c8g0cbwxq4qbm5kawq00yydvwfza";
+    url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
+    sha256 = "sha256-aaEL3xJZkFw78zo3IyauWJM9kOo0rJTUSKmWsv9xQZ8=";
     stripRoot = false;
   };
 
