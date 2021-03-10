From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wings: 2.2.4 -> 2.2.6.1
Date: Wed, 10 Mar 2021 06:43:31 +0000
Message-ID: <115704.patch.fa8c371bfeaa@nixpkgs.nixlore.dev>
In-Reply-To: <115704@nixpkgs.nixlore.dev>
References: <115704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115704/commits/fa8c371bfeaa4b7d54fcc8c58cc0851b46820b8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/wings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
index ef8d4b5096e6..95c800ab3d5a 100644
--- a/pkgs/applications/graphics/wings/default.nix
+++ b/pkgs/applications/graphics/wings/default.nix
@@ -1,10 +1,10 @@
 { fetchurl, lib, stdenv, erlang, cl, libGL, libGLU, runtimeShell }:
 
 stdenv.mkDerivation rec {
-  name = "wings-2.2.4";
+  name = "wings-2.2.6.1";
   src = fetchurl {
     url = "mirror://sourceforge/wings/${name}.tar.bz2";
-    sha256 = "1xcmifs4vq2810pqqvsjsm8z3lz24ys4c05xkh82nyppip2s89a3";
+    sha256 = "sha256-lO26QgEmgv/OwWEXKC8CjPs52qKdvTkCN0bSkPgzpLQ=";
   };
 
   ERL_LIBS = "${cl}/lib/erlang/lib";
