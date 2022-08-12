From: "Grace Dinh" <git@contact.dinh.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scalapack: add gdinh to maintainers
Date: Fri, 12 Aug 2022 00:51:09 +0000
Message-ID: <186209.patch.2464f69c9482@nixpkgs.nixlore.dev>
In-Reply-To: <186209@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209/commits/2464f69c9482365a61eef824b8f6a0cdb50f0e79
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/scalapack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
index 4f41cdb5fb7e..c0abcf6da659 100644
--- a/pkgs/development/libraries/science/math/scalapack/default.nix
+++ b/pkgs/development/libraries/science/math/scalapack/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     description = "Library of high-performance linear algebra routines for parallel distributed memory machines";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ costrouc markuskowa ];
+    maintainers = with maintainers; [ costrouc markuskowa gdinh ];
     # xslu and xsllt tests fail on x86 darwin
     broken = stdenv.isDarwin && stdenv.isx86_64;
   };
