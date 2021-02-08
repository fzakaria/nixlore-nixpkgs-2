From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] [nix-update-cpan] perlPackages.JSONPP: 4.05 -> 4.06
Date: Mon, 08 Feb 2021 11:37:11 +0000
Message-ID: <112386.patch.10bfab7254a0@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/10bfab7254a0846abc3f66577173d927eee8df4c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e3ef6170f45a..e176a44fc464 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10846,10 +10846,10 @@ let
 
   JSONPP = buildPerlPackage {
     pname = "JSON-PP";
-    version = "4.05";
+    version = "4.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.05.tar.gz";
-      sha256 = "1kphifz5zzyjnn4s9d8dynvinm76bbsf1b7a7bs48kfgpjkbr8nm";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.06.tar.gz";
+      sha256 = "0ynjp85f6iggbvdp06k0wryn675r8m71fr9p63i6s5fw0lpcmi3h";
     };
     meta = {
       description = "JSON::XS compatible pure-Perl module";
