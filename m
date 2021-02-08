From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] [nix-update-cpan] perlPackages.BusinessISBN: 3.005 -> 3.006
Date: Mon, 08 Feb 2021 11:36:21 +0000
Message-ID: <112386.patch.28ba92ff55c3@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/28ba92ff55c3c8efaaf5d3c3d7e318df4d99e6cf
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6f5408ef8b5b..7895fff9f129 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1431,10 +1431,10 @@ let
 
   BusinessISBN = buildPerlPackage {
     pname = "Business-ISBN";
-    version = "3.005";
+    version = "3.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Business-ISBN-3.005.tar.gz";
-      sha256 = "0aifzqj3xvxi8x0103ddpb2bagfsz15c71k69vdpcqy582pgnc35";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Business-ISBN-3.006.tar.gz";
+      sha256 = "16lwj7qc97x056s0jprxvwl6hfsbd2z3wc14pp6q1ysg6mlgxzn1";
     };
     propagatedBuildInputs = [ BusinessISBNData ];
     meta = {
