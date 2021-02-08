From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] [nix-update-cpan] perlPackages.TestOutput: 1.031 -> 1.032
Date: Mon, 08 Feb 2021 11:37:55 +0000
Message-ID: <112386.patch.d7b5596e080c@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/d7b5596e080c84f11707a97479e0869927f071a4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ef583ef70a5e..a562cbccc0b2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20807,12 +20807,12 @@ let
 
   TestOutput = buildPerlPackage {
     pname = "Test-Output";
-    version = "1.031";
+    version = "1.032";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Test-Output-1.031.tar.gz";
-      sha256 = "193y1xjvgc1p9pdgdwps2127knvpz9wc1xh6gmr74y3ihmqz7f7q";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Test-Output-1.032.tar.gz";
+      sha256 = "0kp4x0f9ib2frds3v2gs0rggjm6p4drgzklw81l0gf7bnppki2k8";
     };
-    propagatedBuildInputs = [ CaptureTiny ];
+    propagatedBuildInputs = [ CaptureTiny SubExporter ];
   };
 
   TestPAUSEPermissions = buildPerlPackage {
