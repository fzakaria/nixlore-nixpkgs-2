From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Fri, 18 Jun 2021 16:03:34 +0000
Message-ID: <127373.patch.dd28b4c270f6@nixpkgs.nixlore.dev>
In-Reply-To: <127373@nixpkgs.nixlore.dev>
References: <127373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127373/commits/dd28b4c270f65fc2e4564dac3db086a64ef32711
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvori/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvori/default.nix b/pkgs/development/libraries/libvori/default.nix
index a75c9d241f8e..242b2ec9dcfe 100644
--- a/pkgs/development/libraries/libvori/default.nix
+++ b/pkgs/development/libraries/libvori/default.nix
@@ -4,13 +4,13 @@ stdenv.mkDerivation rec {
   pname = "libvori";
   version = "210412";
 
-  nativeBuildInputs = [ cmake ];
-
   src = fetchurl {
     url = "https://brehm-research.de/files/${pname}-${version}.tar.gz";
     sha256 = "1b4hpwibf3k7gl6n984l3wdi0zyl2fmpz84m9g2di4yhm6p8c61k";
   };
 
+  nativeBuildInputs = [ cmake ];
+
   meta = with lib; {
     description = "Library for Voronoi intergration of electron densities";
     homepage = "https://brehm-research.de/libvori.php";
