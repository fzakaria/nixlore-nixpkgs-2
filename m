From: "Paul S" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/compression/mozlz4a/default.nix
Date: Fri, 14 Oct 2022 17:06:04 +0000
Message-ID: <196021.patch.274698ddc9ed@nixpkgs.nixlore.dev>
In-Reply-To: <196021@nixpkgs.nixlore.dev>
References: <196021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196021/commits/274698ddc9eda8efb2031b0280020cf9a6dee8cf
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 pkgs/tools/compression/mozlz4a/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/mozlz4a/default.nix b/pkgs/tools/compression/mozlz4a/default.nix
index 25d2dbee8d1b..84f099819a88 100644
--- a/pkgs/tools/compression/mozlz4a/default.nix
+++ b/pkgs/tools/compression/mozlz4a/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "A script to handle Mozilla's mozlz4 files";
     license = lib.licenses.bsd2;
     maintainers = [lib.maintainers.raskin];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
     homepage = "https://gist.githubusercontent.com/Tblue/62ff47bef7f894e92ed5";
   };
 }
