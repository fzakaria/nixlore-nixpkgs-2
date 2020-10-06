From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] [cpan2nix] perlPackages.CryptSSLeay: cleanup
Date: Tue, 06 Oct 2020 08:28:48 +0000
Message-ID: <99709.patch.73a0a3aeb540@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/73a0a3aeb540023c1517609debecd49e60a83d9b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1ee6d0f06b7e..bf0735ecc21b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4213,7 +4213,7 @@ let
 
     makeMakerFlags = "--libpath=${pkgs.openssl.out}/lib --incpath=${pkgs.openssl.dev}/include";
     buildInputs = [ PathClass ];
-    propagatedBuildInputs = [ LWPProtocolHttps BytesRandomSecure ];
+    propagatedBuildInputs = [ BytesRandomSecure LWPProtocolHttps ];
   };
 
   CSSDOM = buildPerlPackage {
