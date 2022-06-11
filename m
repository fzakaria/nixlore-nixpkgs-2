From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gforth: unmark broken on darwin
Date: Sat, 11 Jun 2022 19:10:05 +0000
Message-ID: <177323.patch.104b50c45c0b@nixpkgs.nixlore.dev>
In-Reply-To: <177323@nixpkgs.nixlore.dev>
References: <177323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177323/commits/104b50c45c0b418cb2b8b196c315155e6b4c5474
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27d4500b618468790febcdf7991f69bad94687e9)
---
 pkgs/development/compilers/gforth/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
index a926c4e8cf9f..c84fa5975abf 100644
--- a/pkgs/development/compilers/gforth/default.nix
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -38,7 +38,6 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    broken = stdenv.isDarwin;
     description = "The Forth implementation of the GNU project";
     homepage = "https://github.com/forthy42/gforth";
     license = lib.licenses.gpl3;
