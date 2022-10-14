From: "Paul S" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Fri, 14 Oct 2022 17:06:05 +0000
Message-ID: <196021.patch.7d0a8f68cb7e@nixpkgs.nixlore.dev>
In-Reply-To: <196021@nixpkgs.nixlore.dev>
References: <196021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196021/commits/7d0a8f68cb7e1b2d22d9d8a66a55b41562b83432
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/mozlz4a/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/mozlz4a/default.nix b/pkgs/tools/compression/mozlz4a/default.nix
index 84f099819a88..2116fa45c3ef 100644
--- a/pkgs/tools/compression/mozlz4a/default.nix
+++ b/pkgs/tools/compression/mozlz4a/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A script to handle Mozilla's mozlz4 files";
     license = lib.licenses.bsd2;
-    maintainers = [lib.maintainers.raskin];
+    maintainers = [lib.maintainers.raskin lib.maintainers.pshirshov lib.maintainers.kira-bruneau];
     platforms = lib.platforms.unix;
     homepage = "https://gist.githubusercontent.com/Tblue/62ff47bef7f894e92ed5";
   };
