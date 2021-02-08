From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] [nix-update-cpan] perlPackages.Logger: 0.037 -> 0.038
Date: Mon, 08 Feb 2021 11:37:16 +0000
Message-ID: <112386.patch.6414539f5752@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/6414539f5752c5910c5d44349614e58fc42c301d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c23dc9153455..bcc6d0190683 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11719,10 +11719,10 @@ let
 
   Logger = buildPerlPackage {
     pname = "Log-ger";
-    version = "0.037";
+    version = "0.038";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-0.037.tar.gz";
-      sha256 = "0f5078g8lkyw09ijpz7dna5xw6yvpd0m283fdrw3s152xmr43qn2";
+      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-0.038.tar.gz";
+      sha256 = "16kgbaly09j48ad44b7i0s66bx885vrb26j6141z5m15rh6zk3b0";
     };
     meta = {
       homepage = "https://metacpan.org/release/Log-ger";
