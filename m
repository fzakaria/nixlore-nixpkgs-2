From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gforth: replace name with pname
Date: Tue, 16 Nov 2021 11:54:24 +0000
Message-ID: <146234.patch.0e00c0b8f3c2@nixpkgs.nixlore.dev>
In-Reply-To: <146234@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234/commits/0e00c0b8f3c2f3eea9ef70daa2eaf02aac2fa464
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
---
 pkgs/development/compilers/gforth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
index a36f8f4a2d38..9b59167d3139 100644
--- a/pkgs/development/compilers/gforth/default.nix
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -14,7 +14,7 @@ let
   bootForth = callPackage ./boot-forth.nix { };
 
 in stdenv.mkDerivation {
-  name = "gforth-${version}";
+  pname = "gforth";
   inherit version;
   src = fetchFromGitHub {
     owner = "forthy42";
