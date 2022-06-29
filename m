From: "Yang, Bo" <pop.atry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdwarf_0_4: 0.4.0 -> 0.4.1
Date: Wed, 29 Jun 2022 20:53:30 +0000
Message-ID: <179620.patch.c1fc59a79565@nixpkgs.nixlore.dev>
In-Reply-To: <179620@nixpkgs.nixlore.dev>
References: <179620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179620/commits/c1fc59a7956543a0ab93be816595987981faae30
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit should fix #177227
---
 pkgs/development/libraries/libdwarf/0.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdwarf/0.4.nix b/pkgs/development/libraries/libdwarf/0.4.nix
index 5d8634bc25b3..bbe93ddbdcc0 100644
--- a/pkgs/development/libraries/libdwarf/0.4.nix
+++ b/pkgs/development/libraries/libdwarf/0.4.nix
@@ -1,7 +1,7 @@
 { callPackage, zlib }:
 callPackage ./common.nix rec {
-  version = "0.4.0";
+  version = "0.4.1";
   url = "https://www.prevanders.net/libdwarf-${version}.tar.xz";
-  sha512 = "30e5c6c1fc95aa28a014007a45199160e1d9ba870b196d6f98e6dd21a349e9bb31bba1bd6817f8ef9a89303bed0562182a7d46fcbb36aedded76c2f1e0052e1e";
+  sha512 = "793fe487de80fe6878f022b90f49ec334a0d7db071ff22a11902db5e3457cc7f3f853945a9ac74de2c40f7f388277f21c5b2e62745bca92d2bb55c51e9577693";
   buildInputs = [ zlib ];
 }
