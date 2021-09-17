From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] spooles: move gfortran to nativeBuildInputs
Date: Fri, 17 Sep 2021 12:20:43 +0000
Message-ID: <138268.patch.2589c35d8554@nixpkgs.nixlore.dev>
In-Reply-To: <138268@nixpkgs.nixlore.dev>
References: <138268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138268/commits/2589c35d8554b21ab98abdebcf535cac8b0aaa0b
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/spooles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/spooles/default.nix b/pkgs/development/libraries/science/math/spooles/default.nix
index 6f4ddb3f787e..6e94d093a2cb 100644
--- a/pkgs/development/libraries/science/math/spooles/default.nix
+++ b/pkgs/development/libraries/science/math/spooles/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, gfortran, perl }:
+{ lib, stdenv, fetchurl, perl }:
 
 stdenv.mkDerivation rec {
   pname = "spooles";
