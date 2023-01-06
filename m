From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] powertop: format with nixpkgs-fmt
Date: Fri, 06 Jan 2023 03:52:34 +0000
Message-ID: <209265.patch.1b28b9c555bb@nixpkgs.nixlore.dev>
In-Reply-To: <209265@nixpkgs.nixlore.dev>
References: <209265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209265/commits/1b28b9c555bbddbc6b9594cff67f3d8a7524ef06
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/powertop/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/powertop/default.nix b/pkgs/os-specific/linux/powertop/default.nix
index f353067094b0..02c2851177a7 100644
--- a/pkgs/os-specific/linux/powertop/default.nix
+++ b/pkgs/os-specific/linux/powertop/default.nix
@@ -1,5 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, gettext, libnl, ncurses, pciutils
-, pkg-config, zlib, autoreconfHook, autoconf-archive, nix-update-script, testers, powertop }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, gettext
+, libnl
+, ncurses
+, pciutils
+, pkg-config
+, zlib
+, autoreconfHook
+, autoconf-archive
+, nix-update-script
+, testers
+, powertop
+}:
 
 stdenv.mkDerivation rec {
   pname = "powertop";
