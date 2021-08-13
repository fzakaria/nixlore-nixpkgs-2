From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/sieve-connect/default.nix
Date: Fri, 13 Aug 2021 08:09:10 +0000
Message-ID: <133717.patch.9df172fab0f2@nixpkgs.nixlore.dev>
In-Reply-To: <133717@nixpkgs.nixlore.dev>
References: <133717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133717/commits/9df172fab0f2f082248d44b28eaf8f4644192510
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/applications/networking/sieve-connect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
index 38893690d1fe..d752dab1567e 100644
--- a/pkgs/applications/networking/sieve-connect/default.nix
+++ b/pkgs/applications/networking/sieve-connect/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildFlags = [ "PERL5LIB=${perlPackages.makePerlPath [ perlPackages.FileSlurp ]}" "bin" "man" ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/man/man1
+    mkdir -p $out/bin
     install -m 755 sieve-connect $out/bin
     installManPage sieve-connect.1
 
