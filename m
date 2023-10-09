From: "David Matthew" <20064752+matt0089@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] man-pages: 5.13 -> 6.05
Date: Mon, 09 Oct 2023 20:24:22 +0000
Message-ID: <260065.patch.45494fcd75e3@nixpkgs.nixlore.dev>
In-Reply-To: <260065@nixpkgs.nixlore.dev>
References: <260065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260065/commits/45494fcd75e3ca5c17956a55402029c83b12c3e1
X-GitHub-Login: matt0089
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/man-pages/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
index 5b33714fc258..c551c0176d86 100644
--- a/pkgs/data/documentation/man-pages/default.nix
+++ b/pkgs/data/documentation/man-pages/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "man-pages";
-  version = "5.13";
+  version = "6.05";
 
   src = fetchurl {
     url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
-    sha256 = "sha256-YU2uPv59/UgJhnY6KiqBeSFQMqWkUmwL5eiZol8Ja4s=";
+    sha256 = "sha256-ibFEXP4uPei9E5dYx48Is3gTz/IXufscjfVf2UB4daY=";
   };
 
   makeFlags = [ "prefix=$(out)" ];
