From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] [nix-update-cpan] perlPackages.CacheFastMmap: 1.54 -> 1.56
Date: Mon, 08 Feb 2021 11:36:23 +0000
Message-ID: <112386.patch.afe6fef3abd5@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/afe6fef3abd52940fc6f0eed527bc8e68dc89dd8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 24061c7cddba..05da5d666a50 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1525,10 +1525,10 @@ let
 
   CacheFastMmap = buildPerlPackage {
     pname = "Cache-FastMmap";
-    version = "1.54";
+    version = "1.56";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROBM/Cache-FastMmap-1.54.tar.gz";
-      sha256 = "0lkrsr582h714jpmh5dv4szz5f7rm466xqxbavj7l9w0p40f4him";
+      url = "mirror://cpan/authors/id/R/RO/ROBM/Cache-FastMmap-1.56.tar.gz";
+      sha256 = "0n91dd8i9pd6szvwx16rdwyk8kpxg55i0ds71zvfjxn8mh6szv4b";
     };
     buildInputs = [ TestDeep ];
   };
