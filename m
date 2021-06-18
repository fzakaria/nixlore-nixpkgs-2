From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/libvori/default.nix
Date: Fri, 18 Jun 2021 16:03:35 +0000
Message-ID: <127373.patch.4ba0878b3cb4@nixpkgs.nixlore.dev>
In-Reply-To: <127373@nixpkgs.nixlore.dev>
References: <127373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127373/commits/4ba0878b3cb44cc5b3bb6f537c6cbf1d52b10761
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvori/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvori/default.nix b/pkgs/development/libraries/libvori/default.nix
index 242b2ec9dcfe..2eb7bffbdf12 100644
--- a/pkgs/development/libraries/libvori/default.nix
+++ b/pkgs/development/libraries/libvori/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, cmake } :
+{ stdenv, lib, fetchurl, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "libvori";
