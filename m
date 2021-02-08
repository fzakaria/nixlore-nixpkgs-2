From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] [nix-update-cpan] perlPackages.MathBase85: 0.4 -> 0.5
Date: Mon, 08 Feb 2021 11:37:22 +0000
Message-ID: <112386.patch.850a76315bc5@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/850a76315bc56c9000686328527031c36b8ae122
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9baab977aab3..bb7c83fa2516 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12253,10 +12253,10 @@ let
 
   MathBase85 = buildPerlPackage {
     pname = "Math-Base85";
-    version = "0.4";
+    version = "0.5";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PT/PTC/Math-Base85-0.4.tar.gz";
-      sha256 = "03cbp5ls98zcj183wjzlzjcrhbc96mw3p1hagzy1yplj1xh5ia4y";
+      url = "mirror://cpan/authors/id/P/PT/PTC/Math-Base85-0.5.tar.gz";
+      sha256 = "1r9l5aklbzaxjl5jx6jwa048vyrbwzr91snqjarrg1qacpxzf18b";
     };
     meta = {
       description = "Perl extension for base 85 numbers, as referenced by RFC 1924";
