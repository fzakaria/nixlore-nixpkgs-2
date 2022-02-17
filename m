From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/graphics/gscan2pdf/default.nix
Date: Thu, 17 Feb 2022 22:18:21 +0000
Message-ID: <160510.patch.2f6d20c47bf1@nixpkgs.nixlore.dev>
In-Reply-To: <160510@nixpkgs.nixlore.dev>
References: <160510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160510/commits/2f6d20c47bf1aeb2d2d51aed9891f2d279bcd970
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gscan2pdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
index 9cce3dfeafab..9d8ae0c8d35f 100644
--- a/pkgs/applications/graphics/gscan2pdf/default.nix
+++ b/pkgs/applications/graphics/gscan2pdf/default.nix
@@ -13,7 +13,7 @@ perlPackages.buildPerlPackage rec {
   version = "2.12.5";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.xz";
+    url = "mirror://sourceforge/gscan2pdf/gscan2pdf-${version}.tar.xz";
     sha256 = "sha256-MFWW9DTJ/svtgN3fbw+zeGpgg3pgIoC9jZ1HkG5p6sc=";
   };
 
