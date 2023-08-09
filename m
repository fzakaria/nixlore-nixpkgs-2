From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rex: 1.14.0 -> 1.14.3
Date: Wed, 09 Aug 2023 19:08:30 +0000
Message-ID: <248178.patch.afeb87f09512@nixpkgs.nixlore.dev>
In-Reply-To: <248178@nixpkgs.nixlore.dev>
References: <248178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248178/commits/afeb87f095126636fdad19536ff8f20bb2deb616
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/rex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/rex/default.nix b/pkgs/tools/system/rex/default.nix
index f27c2d1fd2af..0befdbd2a1e0 100644
--- a/pkgs/tools/system/rex/default.nix
+++ b/pkgs/tools/system/rex/default.nix
@@ -1,10 +1,10 @@
-{ pkgs, lib, fetchurl, fetchpatch, perl, perlPackages, rsync, which, installShellFiles, ... }:
+{ pkgs, lib, fetchurl, fetchpatch, perlPackages, rsync, which, installShellFiles, ... }:
 perlPackages.buildPerlPackage rec {
   pname = "Rex";
-  version = "1.14.0";
+  version = "1.14.3";
   src = fetchurl {
     url = "mirror://cpan/authors/id/F/FE/FERKI/Rex-${version}.tar.gz";
-    hash = "sha256-RHxJbkaEjKF9lkl6JYFp2pvcKQurRGUU7FfM/m5lSz8=";
+    hash = "sha256-An0wQu+UC2dZDlmJ6W8irh5nunRIlcXdPbVpwFE3Alw=";
   };
 
   buildInputs = with perlPackages; [
