From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scaleft: 1.45.4 -> 1.67.4
Date: Thu, 10 Aug 2023 12:16:30 +0000
Message-ID: <248341.patch.0f2fff269d77@nixpkgs.nixlore.dev>
In-Reply-To: <248341@nixpkgs.nixlore.dev>
References: <248341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248341/commits/0f2fff269d775522836c92ea02bb6298274a50a5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/scaleft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/scaleft/default.nix b/pkgs/applications/networking/scaleft/default.nix
index 1f340a703611..ca6ccb5561b5 100644
--- a/pkgs/applications/networking/scaleft/default.nix
+++ b/pkgs/applications/networking/scaleft/default.nix
@@ -1,13 +1,13 @@
-{ lib, stdenv, fetchurl, rpmextract, patchelf, bash }:
+{ lib, stdenv, fetchurl, rpmextract, patchelf, bash, testers, scaleft }:
 
 stdenv.mkDerivation rec {
   pname = "scaleft";
-  version = "1.45.4";
+  version = "1.67.4";
 
   src =
     fetchurl {
       url = "http://pkg.scaleft.com/rpm/scaleft-client-tools-${version}-1.x86_64.rpm";
-      sha256 = "1yskybjba9ljy1wazddgrm7a4cc72i1xbk7sxnjpcq4hdy3b50l0";
+      sha256 = "kRCShTMKf5qKFth/8H8XHLj12YIVQ9G5f2MvVJRtyDs=";
     };
 
   nativeBuildInputs = [ patchelf rpmextract ];
