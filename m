From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] [nix-update-cpan] perlPackages.Gtk2GladeXML: 1.007 -> 1.008
Date: Mon, 08 Feb 2021 11:36:59 +0000
Message-ID: <112386.patch.41aca562d550@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/41aca562d55096cf88ec783998a64c193545799b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5cc087e84190..a709f88bc2e1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9046,10 +9046,10 @@ let
 
   Gtk2GladeXML = buildPerlPackage {
     pname = "Gtk2-GladeXML";
-    version = "1.007";
+    version = "1.008";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TS/TSCH/Gtk2-GladeXML-1.007.tar.gz";
-      sha256 = "50240a2bddbda807c8f8070de941823b7bf3d288a13be6d0d6563320b42c445a";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-GladeXML-1.008.tar.gz";
+      sha256 = "13pkfj1fx0vpip5ypkqm06j4vbjs58ljfmzwvv2adz4ajn4gqvjz";
     };
     propagatedBuildInputs = [ pkgs.gnome2.libglade pkgs.gtk2 Gtk2 ];
     meta = {
