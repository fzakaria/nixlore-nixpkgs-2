From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/perl-packages.nix
Date: Sat, 23 Oct 2021 17:37:37 +0000
Message-ID: <142679.patch.fc5d73448124@nixpkgs.nixlore.dev>
In-Reply-To: <142679@nixpkgs.nixlore.dev>
References: <142679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142679/commits/fc5d7344812420d571f3f0eff75925b5c37ccb77
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 33f3e6ac6ed6..da50de8497bb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3525,7 +3525,6 @@ let
       url = "mirror://cpan/authors/id/P/PM/PMQS/Compress-Raw-Lzma-2.101.tar.gz";
       sha256 = "bb267fd31981eda11f444038f8a0fca4b94a51ae61b2db71246abf6a4d322a36";
     };
-    buildInputs = [ pkgs.xz ];
     preConfigure = ''
       cat > config.in <<EOF
         INCLUDE      = ${pkgs.xz.dev}/include
