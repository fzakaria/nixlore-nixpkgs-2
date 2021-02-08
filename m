From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] [nix-update-cpan] perlPackages.SetObject: 1.40 -> 1.41
Date: Mon, 08 Feb 2021 11:37:45 +0000
Message-ID: <112386.patch.8ec71ec044ca@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/8ec71ec044ca44101922c974f499603161cdf4cf
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d50fd52b8220..f3cf277486fc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18260,10 +18260,10 @@ let
 
   SetObject = buildPerlPackage {
     pname = "Set-Object";
-    version = "1.40";
+    version = "1.41";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RURBAN/Set-Object-1.40.tar.gz";
-      sha256 = "1c4d8464c13e6d94957cf021ce603c961b08f52db6a9eaf5a5b0d37868cd37b7";
+      url = "mirror://cpan/authors/id/R/RU/RURBAN/Set-Object-1.41.tar.gz";
+      sha256 = "1h3cdlhnnsv1swpvvijw7bmm3yzq7qrw97791cdv4qkadnzkyrms";
     };
     meta = {
       description = "Unordered collections (sets) of Perl Objects";
