From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] [nix-update-cpan] perlPackages.MacPasteboard: 0.011 -> 0.012
Date: Mon, 08 Feb 2021 11:37:20 +0000
Message-ID: <112386.patch.95247fae0fea@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/95247fae0fea9b674d99a30b244c12af9e3bae0c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d5e4001e2289..a14e36e50a69 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12041,10 +12041,10 @@ let
 
   MacPasteboard = buildPerlPackage {
     pname = "Mac-Pasteboard";
-    version = "0.011";
+    version = "0.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/W/WY/WYANT/Mac-Pasteboard-0.011.tar.gz";
-      sha256 = "1a82pacp6pph3y2agdihzr4vc0phx85mq5am9czc81g8n484b35x";
+      url = "mirror://cpan/authors/id/W/WY/WYANT/Mac-Pasteboard-0.012.tar.gz";
+      sha256 = "1xi0s5ziyy8ys03104fsdvmj9sl07lbds791z93a9vhfqq99wr0b";
     };
     meta = with lib; {
       description = "Manipulate Mac OS X pasteboards";
