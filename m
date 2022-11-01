From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixup license versions
Date: Tue, 01 Nov 2022 22:16:41 +0000
Message-ID: <199052.patch.22af673b573e@nixpkgs.nixlore.dev>
In-Reply-To: <199052@nixpkgs.nixlore.dev>
References: <199052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199052/commits/22af673b573ef2fc70582d74dc7a7a6f6acf4782
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index cecc186c6977..7857bfa0e355 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -62,8 +62,8 @@ let self = stdenv.mkDerivation rec {
     homepage = "https://gmplib.org/";
     description = "GNU multiple precision arithmetic library";
     license = with licenses; [
-      lgpl3
-      gpl2
+      lgpl3Only
+      gpl2Only
     ];
 
     longDescription =
