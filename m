From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] [nix-update-cpan] perlPackages.CryptCBC: 2.33 -> 3.00
Date: Mon, 08 Feb 2021 11:36:36 +0000
Message-ID: <112386.patch.16d2a0bd49a0@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/16d2a0bd49a07b7e2f2e3cb9dda99164ac9e5cc2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 422b3f2eb210..373718f0ee79 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3932,11 +3932,12 @@ let
 
   CryptCBC = buildPerlPackage {
     pname = "Crypt-CBC";
-    version = "2.33";
+    version = "3.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LD/LDS/Crypt-CBC-2.33.tar.gz";
-      sha256 = "0ig698lmpjz7fslnznxm0609lvlnvf4f3s370082nzycnqhxww3a";
+      url = "mirror://cpan/authors/id/L/LD/LDS/Crypt-CBC-3.00.tar.gz";
+      sha256 = "1n0vnl27yw805xsfan4ma91g1pja0jmjfm61zz25aqgdr022vsgr";
     };
+    propagatedBuildInputs = [ CryptPBKDF2 ];
   };
 
   CryptCurve25519 = buildPerlPackage {
