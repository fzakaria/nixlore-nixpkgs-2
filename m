From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] calc: rewrite the arguments attrset
Date: Sun, 23 Apr 2023 23:49:07 +0000
Message-ID: <227895.patch.3a90e3e3c0d5@nixpkgs.nixlore.dev>
In-Reply-To: <227895@nixpkgs.nixlore.dev>
References: <227895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227895/commits/3a90e3e3c0d5d7f0489b2a75f14fb7d2fee85dcf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/calc/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/calc/default.nix b/pkgs/applications/science/math/calc/default.nix
index 041dde8bac3c..74c8454a5c38 100644
--- a/pkgs/applications/science/math/calc/default.nix
+++ b/pkgs/applications/science/math/calc/default.nix
@@ -1,5 +1,12 @@
-{ stdenv, lib, fetchurl, util-linux, makeWrapper
-, enableReadline ? true, readline, ncurses }:
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, ncurses
+, readline
+, util-linux
+, enableReadline ? true
+}:
 
 stdenv.mkDerivation rec {
   pname = "calc";
