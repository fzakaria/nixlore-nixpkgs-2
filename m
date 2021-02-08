From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] [nix-update-cpan] perlPackages.DBDCSV: 0.56 -> 0.57
Date: Mon, 08 Feb 2021 11:36:46 +0000
Message-ID: <112386.patch.64139eff205b@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/64139eff205be79e841bbd1f2660ba2dea9e96f6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 228a17fa68a0..825b3ff569e0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5595,10 +5595,10 @@ let
 
   DBDCSV = buildPerlPackage {
     pname = "DBD-CSV";
-    version = "0.56";
+    version = "0.57";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBD-CSV-0.56.tgz";
-      sha256 = "16rhgchwlnnvjklca0d4sa3lmlj29zc0iwclk41y5fz6kg8c2qjs";
+      url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBD-CSV-0.57.tgz";
+      sha256 = "0jijrm74bfmlszzwiny80fmr106jyjxl55a6zls90cwizy2c53ky";
     };
     propagatedBuildInputs = [ DBI SQLStatement TextCSV_XS ];
   };
