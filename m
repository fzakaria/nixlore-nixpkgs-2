From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gforth: remove useless comment
Date: Tue, 16 Nov 2021 11:54:25 +0000
Message-ID: <146234.patch.1a5c6d8d551c@nixpkgs.nixlore.dev>
In-Reply-To: <146234@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234/commits/1a5c6d8d551c44242d2d31965534dcb2cf5b79cb
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/compilers/gforth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
index 9b59167d3139..22a7d35ec8f9 100644
--- a/pkgs/development/compilers/gforth/default.nix
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation {
 
   passthru = { inherit bootForth; };
 
-  configureFlags = # [ "--enable-lib" ] ++
+  configureFlags =
     lib.optional stdenv.isDarwin [ "--build=x86_64-apple-darwin" ];
 
   postInstall = ''
