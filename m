From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] [nix-update-cpan] perlPackages.NetSFTPForeign: 1.91 -> 1.93
Date: Mon, 08 Feb 2021 11:37:34 +0000
Message-ID: <112386.patch.60a00520b73e@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386/commits/60a00520b73e9903ad61f689d023afcf21c07aad
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index edb8556b9131..472ab9a98c11 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15513,10 +15513,10 @@ let
 
   NetSFTPForeign = buildPerlPackage {
     pname = "Net-SFTP-Foreign";
-    version = "1.91";
+    version = "1.93";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SALVA/Net-SFTP-Foreign-1.91.tar.gz";
-      sha256 = "b7395081314f26f3b93c857d65e9c80a04a63709df698583f22a360ffce7e178";
+      url = "mirror://cpan/authors/id/S/SA/SALVA/Net-SFTP-Foreign-1.93.tar.gz";
+      sha256 = "0yhg3ajzsg746xz827yqa5ja9xxym1h503l06jj3v1vn10jn8zbc";
     };
     propagatedBuildInputs = [ pkgs.openssl ];
     patchPhase = ''
