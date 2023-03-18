From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] https://github.com/NixOS/nixpkgs/pull/218477#discussion_r1118125573
Date: Sat, 18 Mar 2023 06:55:15 +0000
Message-ID: <221784.patch.6b0e09670d4b@nixpkgs.nixlore.dev>
In-Reply-To: <221784@nixpkgs.nixlore.dev>
References: <221784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221784/commits/6b0e09670d4b0edb7ac3d24503a2a9a5a081dc5a
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spandsp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
index c4ba98275aaa..b7fa9388e75c 100644
--- a/pkgs/development/libraries/spandsp/default.nix
+++ b/pkgs/development/libraries/spandsp/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, audiofile, libtiff, buildPackages
 , fetchpatch
 , autoreconfHook }:
+
 stdenv.mkDerivation rec {
   version = "0.0.6";
   pname = "spandsp";
