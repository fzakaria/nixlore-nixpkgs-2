From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libjxl/default.nix
Date: Sun, 08 Nov 2020 19:51:34 +0000
Message-ID: <103160.patch.91ce10471138@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160/commits/91ce1047113854a69a2274bd41659154ca99e6a5
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libjxl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 37bd7e4efc4b..d33b2bc3bb58 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -17,7 +17,6 @@
 }:
 
 stdenv.mkDerivation rec {
-
   pname = "libjxl";
   version = "unstable-2021-06-22";
 
