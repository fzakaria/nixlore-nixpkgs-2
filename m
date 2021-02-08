From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] [nix-update-cpan] perlPackages.FileLoadLines: 1.01 -> 1.020.2
Date: Mon, 08 Feb 2021 11:36:51 +0000
Message-ID: <112386.patch.0034f1cfffab@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/0034f1cfffab567ab1637f5c8fc8d4bf3e336fa0
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 046f4b3b978a..eac6420ae4e4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7975,10 +7975,10 @@ let
 
   FileLoadLines = buildPerlPackage {
     pname = "File-LoadLines";
-    version = "1.01";
+    version = "1.020.2";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JV/JV/File-LoadLines-1.01.tar.gz";
-      sha256 = "1lar8s1mc4d36lhxgqyk3hpwdc1bk6j6dfdzzacbjz4zlim6x33f";
+      url = "mirror://cpan/authors/id/J/JV/JV/File-LoadLines-1.020.2.tar.gz";
+      sha256 = "19wpq4xdw51nixyg53hq01wr9mg8as1q08hv0js7xcp4ykysaa0s";
     };
     buildInputs = [ TestException ];
     meta = {
