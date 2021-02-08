From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] [nix-update-cpan] perlPackages.TestFile: 1.443 -> 1.444
Date: Mon, 08 Feb 2021 11:37:52 +0000
Message-ID: <112386.patch.0a1b7cca4367@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/0a1b7cca4367cd05d746017c50f59c52c8c4a80b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d4e72a1ac159..f39809d8183a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20337,10 +20337,10 @@ let
 
   TestFile = buildPerlPackage {
     pname = "Test-File";
-    version = "1.443";
+    version = "1.444";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Test-File-1.443.tar.gz";
-      sha256 = "61b4a6ab8f617c8c7b5975164cf619468dc304b6baaaea3527829286fa58bcd5";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Test-File-1.444.tar.gz";
+      sha256 = "0195dnvwxxphwbglw6cjid3j7kq15xg46lr7r4468idvadyal6c7";
     };
     buildInputs = [ Testutf8 ];
     meta = {
