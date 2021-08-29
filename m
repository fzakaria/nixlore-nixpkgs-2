From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Remove unused argument
Date: Sun, 29 Aug 2021 05:01:50 +0000
Message-ID: <136078.patch.8aba6dcb1f47@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078/commits/8aba6dcb1f473d3df56c505ae821e420069f7221
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dwz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
index 5099a3a5a1e8..29708ac23899 100644
--- a/pkgs/development/tools/misc/dwz/default.nix
+++ b/pkgs/development/tools/misc/dwz/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cmake, elfutils }:
+{ lib, stdenv, fetchurl, elfutils }:
 
 stdenv.mkDerivation rec {
   pname = "dwz";
