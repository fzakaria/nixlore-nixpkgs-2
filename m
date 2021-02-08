From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] [nix-update-cpan] perlPackages.NetHTTP: 6.19 -> 6.20
Date: Mon, 08 Feb 2021 11:37:33 +0000
Message-ID: <112386.patch.2e97e1a310ed@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/2e97e1a310ed1ea775ada8089b6d0b6037644e92
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8b04bfefbc04..edb8556b9131 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15250,10 +15250,10 @@ let
 
   NetHTTP = buildPerlPackage {
     pname = "Net-HTTP";
-    version = "6.19";
+    version = "6.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/Net-HTTP-6.19.tar.gz";
-      sha256 = "52b76ec13959522cae64d965f15da3d99dcb445eddd85d2ce4e4f4df385b2fc4";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/Net-HTTP-6.20.tar.gz";
+      sha256 = "07lzfycza7qqxli18xgsnqwiwxapl0b64z33wfw62aai4hm7nllj";
     };
     propagatedBuildInputs = [ URI ];
     __darwinAllowLocalNetworking = true;
