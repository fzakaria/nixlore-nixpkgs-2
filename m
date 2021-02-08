From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] [nix-update-cpan] perlPackages.TemplateTiny: 1.12 -> 1.13
Date: Mon, 08 Feb 2021 11:37:49 +0000
Message-ID: <112386.patch.6350618b87db@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/6350618b87dbd254097cb5b64919dc8bbed2987e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cb56cf83e65a..6f3936b14e46 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19588,10 +19588,10 @@ let
 
   TemplateTiny = buildPerlPackage {
     pname = "Template-Tiny";
-    version = "1.12";
+    version = "1.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AD/ADAMK/Template-Tiny-1.12.tar.gz";
-      sha256 = "073e062c630b51dfb725cd6485a329155cb72d5c596e8cb698eb67c4566f0a4a";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Template-Tiny-1.13.tar.gz";
+      sha256 = "0zmzcp87bgairz9n71pmd7ypxh8q58fqy918d4a9firf7c4g6liv";
     };
     meta = {
       description = "Template Toolkit reimplemented in as little code as possible";
