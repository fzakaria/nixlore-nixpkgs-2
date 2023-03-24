From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update default.nix
Date: Fri, 24 Mar 2023 21:26:24 +0000
Message-ID: <222953.patch.3d9eb6c3912c@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/3d9eb6c3912ca0f34cf44445d554121be45fa9ce
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 2999c3f40776..1b77c1251a19 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -1,4 +1,4 @@
-{ sstdenv, fetchurl, bash, findutils, gawk, grep, sed, tar }:
+{ stdenv, fetchurl, bash, findutils, gawk, grep, sed, tar }:
 
 
 stdenv.mkDerivation rec {
