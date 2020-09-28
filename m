From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] libvirt: update source URLs to https
Date: Mon, 28 Sep 2020 22:20:36 +0000
Message-ID: <99043.patch.3acb90e7dd30@nixpkgs.nixlore.dev>
In-Reply-To: <99043@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043/commits/3acb90e7dd30752f34aa916a3f475d42cf1070d4
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index b8edf1168a28..c89679ed6fa6 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -22,12 +22,12 @@ in stdenv.mkDerivation rec {
   src =
     if buildFromTarball then
       fetchurl {
-        url = "http://libvirt.org/sources/${pname}-${version}.tar.xz";
+        url = "https://libvirt.org/sources/${pname}-${version}.tar.xz";
         sha256 = "1y8y13zvh820f4b15287wb77wq7ra7kbfnpblzhm1dki5pfjvrcl";
       }
     else
       fetchgit {
-        url = "git://libvirt.org/libvirt.git";
+        url = "https://libvirt.org/git/libvirt.git";
         rev = "v${version}";
         sha256 = "09hsbm2qmx0jfmm418rf5lx374g85bwgg0kzlga62x5180jhsssn";
         fetchSubmodules = true;
