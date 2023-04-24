From: "Fernando Ayats" <ayatsfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graph-easy: change pname to graph-easy
Date: Mon, 24 Apr 2023 09:48:55 +0000
Message-ID: <227938.patch.cc782a953dc2@nixpkgs.nixlore.dev>
In-Reply-To: <227938@nixpkgs.nixlore.dev>
References: <227938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227938/commits/cc782a953dc252dca4774364fd4f1be2dfafb03a
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/graph-easy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/graph-easy/default.nix b/pkgs/tools/graphics/graph-easy/default.nix
index b12a56c963e9..4f3b89eea917 100644
--- a/pkgs/tools/graphics/graph-easy/default.nix
+++ b/pkgs/tools/graphics/graph-easy/default.nix
@@ -1,7 +1,7 @@
 { lib, perlPackages, fetchurl }:
 
 perlPackages.buildPerlPackage {
-  pname = "Graph-Easy";
+  pname = "graph-easy";
   version = "0.76";
   src = fetchurl {
     url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Graph-Easy-0.76.tar.gz";
