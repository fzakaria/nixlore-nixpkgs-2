From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flink: 1.14.0 -> 1.14.2
Date: Wed, 22 Dec 2021 15:52:25 +0000
Message-ID: <151776.patch.63840cef0ea2@nixpkgs.nixlore.dev>
In-Reply-To: <151776@nixpkgs.nixlore.dev>
References: <151776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151776/commits/63840cef0ea27353929255088cabadb79ce90b69
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-44228 and CVE-2021-45046 (#150288).
---
 pkgs/applications/networking/cluster/flink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/flink/default.nix b/pkgs/applications/networking/cluster/flink/default.nix
index 55f3e23ad6c3..8b93b88be55a 100644
--- a/pkgs/applications/networking/cluster/flink/default.nix
+++ b/pkgs/applications/networking/cluster/flink/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "flink";
-  version = "1.14.0";
+  version = "1.14.2";
 
   src = fetchurl {
     url = "mirror://apache/flink/${pname}-${version}/${pname}-${version}-bin-scala_2.11.tgz";
-    sha256 = "149b9ae774022acc0109dced893ca2d73430627a612be17ff12de8734464aff8";
+    sha256 = "1rm2x66179ybfyc8v3va3svjxrnkslqn3dc84qkglqjaiqciadnr";
   };
 
   nativeBuildInputs = [ makeWrapper ];
