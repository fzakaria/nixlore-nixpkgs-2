From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestions from code review
Date: Mon, 21 Mar 2022 00:54:12 +0000
Message-ID: <165042.patch.7c0f6558cf88@nixpkgs.nixlore.dev>
In-Reply-To: <165042@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042/commits/7c0f6558cf88508c1d524a146197da1bb9bc8925
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyside2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index 0707e3e9aec3..3b638dcf2980 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -1,6 +1,7 @@
-{ python, fetchurl, lib, stdenv,
-  cmake, ninja, qt5, shiboken2,
-  enableQtwebengine ? true }:
+{ python, fetchurl, lib, stdenv
+, cmake, ninja, qt5, shiboken2,
+, enableQtwebengine ? true
+}:
 
 stdenv.mkDerivation rec {
   pname = "pyside2";
