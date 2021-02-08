From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] [nix-update-cpan] perlPackages.PodStrip: 1.02 -> 1.100
Date: Mon, 08 Feb 2021 11:37:42 +0000
Message-ID: <112386.patch.f5b274d3eaa2@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/f5b274d3eaa21991f35f90ba7327b53fa39746cd
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2fbd735867bb..5a9b4429dda6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17628,10 +17628,10 @@ let
 
   PodStrip = buildPerlModule {
      pname = "Pod-Strip";
-     version = "1.02";
+     version = "1.100";
      src = fetchurl {
-       url = "mirror://cpan/authors/id/D/DO/DOMM/Pod-Strip-1.02.tar.gz";
-       sha256 = "1zsjfw2cjq1bd3ppl67fdvrx46vj9lina0c3cv9qgk5clzvaq3fq";
+       url = "mirror://cpan/authors/id/D/DO/DOMM/Pod-Strip-1.100.tar.gz";
+       sha256 = "1kflmrs6kjzn81vn0ybwjvqadc0mpkq44kxswzpyrjm93xk6ll37";
      };
      meta = {
        description = "Remove POD from Perl code";
