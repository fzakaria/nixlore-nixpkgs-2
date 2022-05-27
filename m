From: "Evgenia Vaartis" <97nomad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mps: build with gcc10
Date: Fri, 27 May 2022 21:16:13 +0000
Message-ID: <175009.patch.e2b0ae9411eb@nixpkgs.nixlore.dev>
In-Reply-To: <175009@nixpkgs.nixlore.dev>
References: <175009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175009/commits/e2b0ae9411eb4613a1f5110dad0264697ab50a01
X-GitHub-Login: 97nomad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mps/default.nix b/pkgs/development/libraries/mps/default.nix
index 81b102d9bc36..4350cc9df808 100644
--- a/pkgs/development/libraries/mps/default.nix
+++ b/pkgs/development/libraries/mps/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, autoreconfHook, sqlite }:
+{ lib, gcc10Stdenv, fetchurl, autoreconfHook, sqlite }:
 
-stdenv.mkDerivation rec {
+gcc10Stdenv.mkDerivation rec {
   pname = "mps";
   version = "1.117.0";
 
