From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] [nix-update-cpan] perlPackages.Gnome2Canvas: 1.004 -> 1.006
Date: Mon, 08 Feb 2021 11:36:54 +0000
Message-ID: <112386.patch.3d67e40a2be5@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/3d67e40a2be50b11fd47b64379ff3e7f15dd3c72
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2df5aecd39a2..2f2ed2256a3f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8795,10 +8795,10 @@ let
 
   Gnome2Canvas = buildPerlPackage {
     pname = "Gnome2-Canvas";
-    version = "1.004";
+    version = "1.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Gnome2-Canvas-1.004.tar.gz";
-      sha256 = "0g42bfmqq5395m55np95pfj4i1qbrmx2ml4zhi4cw4sx4fdv7drr";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Gnome2-Canvas-1.006.tar.gz";
+      sha256 = "0hmbwmnm6n462lgh7n0hhd51wmrsalwvckkba7bf47cj733nf1k9";
     };
     buildInputs = [ pkgs.gnome2.libgnomecanvas ];
     meta = {
