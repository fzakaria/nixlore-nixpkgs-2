From: "Christian Luetke Stetzkamp" <clkamp@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rcs: cleanup remove unecessary input
Date: Tue, 19 Apr 2022 09:28:36 +0000
Message-ID: <169299.patch.cd8f1c2f1118@nixpkgs.nixlore.dev>
In-Reply-To: <169299@nixpkgs.nixlore.dev>
References: <169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169299/commits/cd8f1c2f111880de24e577599edbcb139eec3571
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/rcs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/rcs/default.nix b/pkgs/applications/version-management/rcs/default.nix
index d46a67a8601e..5f2f9aab2b3c 100644
--- a/pkgs/applications/version-management/rcs/default.nix
+++ b/pkgs/applications/version-management/rcs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, buildPackages, diffutils, ed, lzip }:
+{ lib, stdenv, fetchurl, buildPackages, diffutils, ed, lzip }:
 
 stdenv.mkDerivation rec {
   pname = "rcs";
