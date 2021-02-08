From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] [nix-update-cpan] perlPackages.ExtUtilsInstall: 2.18 -> 2.20
Date: Mon, 08 Feb 2021 11:36:49 +0000
Message-ID: <112386.patch.fddfb3541cf3@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/fddfb3541cf36519599ba42dcb40668802631f2b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index abafcdfea0cb..83bd09b56796 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7453,10 +7453,10 @@ let
 
   ExtUtilsInstall = buildPerlPackage {
     pname = "ExtUtils-Install";
-    version = "2.18";
+    version = "2.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/ExtUtils-Install-2.18.tar.gz";
-      sha256 = "1i9hgvk3wcyshigfwvlrm2qilh8xvb7lfk3qdjrbnrrvl9xqgpg5";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/ExtUtils-Install-2.20.tar.gz";
+      sha256 = "0j4ihbfcx5p1p09r1b308wi5byvp49d7s0qyv05a3c4lmg2z38d4";
     };
     meta = {
       description = "Install files from here to there";
