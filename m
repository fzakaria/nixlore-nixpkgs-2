From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] [nix-update-cpan] perlPackages.IO: 1.42 -> 1.45
Date: Mon, 08 Feb 2021 11:37:04 +0000
Message-ID: <112386.patch.6ec45a246d2b@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/6ec45a246d2b5b471cc30069e60ff735f8a0b84e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6cefe961c726..232cff884f64 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10227,10 +10227,10 @@ let
 
   IO = buildPerlPackage {
     pname = "IO";
-    version = "1.42";
+    version = "1.45";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-1.42.tar.gz";
-      sha256 = "eec5cc33a6cddba8b5d2425b60752882add7e4d41b7431a0ea4dcd73cc1f8cca";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-1.45.tar.gz";
+      sha256 = "0071f99bxpsl2rk2ykf2ykrnfsp1lqslmvz0c3bpwaxdhqx4n41v";
     };
     doCheck = false;
     meta = {
