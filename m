From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] [cpan2nix] perlPackages.ApacheAuthCookie: cleanup
Date: Tue, 06 Oct 2020 08:28:39 +0000
Message-ID: <99709.patch.cdf9dccc6bed@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/cdf9dccc6bedeedd47756ddd6a7f67646aff4596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2428e85ed3f0..2f4e13efa181 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -426,7 +426,7 @@ let
     pname = "Apache-AuthCookie";
     version = "3.30";
     src = fetchurl {
-      url = mirror://cpan/authors/id/M/MS/MSCHOUT/Apache-AuthCookie-3.30.tar.gz;
+      url = "mirror://cpan/authors/id/M/MS/MSCHOUT/Apache-AuthCookie-3.30.tar.gz";
       sha256 = "1f71b94d3d55a950a4b32dae4e90f6e76c8157508a7e2aee50621b179aadb1fb";
     };
     buildInputs = [ ApacheTest ];
