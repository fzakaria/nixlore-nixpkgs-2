From: "Florian Engel" <florianengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.39.7 -> 11.39.11
Date: Fri, 29 Jan 2021 19:47:36 +0000
Message-ID: <111195.patch.9e904c74d3f4@nixpkgs.nixlore.dev>
In-Reply-To: <111195@nixpkgs.nixlore.dev>
References: <111195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111195/commits/9e904c74d3f4ac75b14352e0badf5fa7f527c903
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/monetdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
index ca284330b30a..80033e406ee3 100644
--- a/pkgs/servers/sql/monetdb/default.nix
+++ b/pkgs/servers/sql/monetdb/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "monetdb";
-  version = "11.39.7";
+  version = "11.39.11";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
-    sha256 = "0qb2hlz42400diahmsbflfjmfnzd5slm6761xhgvh8s4rjfqm21w";
+    sha256 = "1b70r4b5m0r0xpy7i76xx0xsmwagsjdcp5j6nqfjcyn1m65ydzvs";
   };
 
   postPatch = ''
