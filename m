From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] [nix-update-cpan] perlPackages.LogLog4perl: 1.53 -> 1.54
Date: Mon, 08 Feb 2021 11:37:17 +0000
Message-ID: <112386.patch.d87e0a1c2ee1@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/d87e0a1c2ee1993c45685727ba63719c75d595d3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bcc6d0190683..3462b9487fc2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11798,10 +11798,10 @@ let
 
   LogLog4perl = buildPerlPackage {
     pname = "Log-Log4perl";
-    version = "1.53";
+    version = "1.54";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/Log-Log4perl-1.53.tar.gz";
-      sha256 = "13n39byny3yif3x6nrj9iriw8jhbhxqavwrrlm277v3f066v9gwg";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/Log-Log4perl-1.54.tar.gz";
+      sha256 = "1gpa08vd71lm24mzzkgzphfbsnymh6z5gfb6fsja7njc7cny9axv";
     };
     meta = {
       homepage = "https://mschilli.github.io/log4perl/";
