From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] [nix-update-cpan] perlPackages.CryptJWT: 0.029 -> 0.031
Date: Mon, 08 Feb 2021 11:36:37 +0000
Message-ID: <112386.patch.e309aa9780e6@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/e309aa9780e69a913a3f3717c5fc54b4dfed10e7
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 373718f0ee79..faca2ad90eae 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4070,10 +4070,10 @@ let
 
   CryptJWT = buildPerlPackage {
     pname = "Crypt-JWT";
-    version = "0.029";
+    version = "0.031";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIK/Crypt-JWT-0.029.tar.gz";
-      sha256 = "0fccff29065a0098eef151deeb33c12c0d68e16a1cb4e7465b26ebbd4c18cd2f";
+      url = "mirror://cpan/authors/id/M/MI/MIK/Crypt-JWT-0.031.tar.gz";
+      sha256 = "07j7pqqacz1dbidkrs0qx15ndvspbqk0858iqphqky9kbm6l91fw";
     };
     propagatedBuildInputs = [ CryptX JSON ];
     meta = {
