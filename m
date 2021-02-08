From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] [nix-update-cpan] perlPackages.IOInteractive: 1.022 -> 1.023
Date: Mon, 08 Feb 2021 11:37:07 +0000
Message-ID: <112386.patch.0b40def4d387@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/0b40def4d387dc7f8de27e45557c1f511e91cc2a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 90c0e946de0f..55ce6e71aae8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10384,10 +10384,10 @@ let
 
   IOInteractive = buildPerlPackage {
     pname = "IO-Interactive";
-    version = "1.022";
+    version = "1.023";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/IO-Interactive-1.022.tar.gz";
-      sha256 = "0ed53b8ae93ae877e98e0d89b7b429e29ccd1ee4c28e952c4ea9aa73d01febdc";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/IO-Interactive-1.023.tar.gz";
+      sha256 = "1gdy4p9q0wdwar8w5hasb10qz5f6ci8g9rdj1q9jl3ja50ml278h";
     };
     meta = {
       description = "Utilities for interactive I/O";
