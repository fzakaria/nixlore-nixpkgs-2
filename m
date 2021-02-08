From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] [nix-update-cpan] perlPackages.PPIxRegexp: 0.076 -> 0.078
Date: Mon, 08 Feb 2021 11:37:41 +0000
Message-ID: <112386.patch.ab4b212082a0@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/ab4b212082a0a2677c433060e517f2cc9013cf2e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e73f800968ae..2fbd735867bb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17088,10 +17088,10 @@ let
 
   PPIxRegexp = buildPerlModule {
     pname = "PPIx-Regexp";
-    version = "0.076";
+    version = "0.078";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/W/WY/WYANT/PPIx-Regexp-0.076.tar.gz";
-      sha256 = "0jh1g83s4m7qlj6c99myvbqayfd9nkff37y0chvlp33j4a9psq0h";
+      url = "mirror://cpan/authors/id/W/WY/WYANT/PPIx-Regexp-0.078.tar.gz";
+      sha256 = "0h5lfi3m08i86hw89yffcsrsq0h0k2v58j47j5yl4m0g4apg725k";
     };
     propagatedBuildInputs = [ PPI ];
     meta = {
