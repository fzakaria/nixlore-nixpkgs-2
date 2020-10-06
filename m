From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] [cpan2nix] perlPackages.CPANMini: cleanup
Date: Tue, 06 Oct 2020 08:28:44 +0000
Message-ID: <99709.patch.ce15ea3842c4@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/ce15ea3842c4b4847d08afc968a76ab6868d92d9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d809c52cc96b..f38b366a6553 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3546,7 +3546,7 @@ let
       sha256 = "5a297afc3e367ad80811464d4eb7e4dd3caff8ba499cdd2b558f6279443a7657";
     };
     nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
-    propagatedBuildInputs = [ FileHomeDir LWP LWPProtocolHttps URI ];
+    propagatedBuildInputs = [ FileHomeDir LWPProtocolHttps ];
     postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
       shortenPerlShebang $out/bin/minicpan
     '';
