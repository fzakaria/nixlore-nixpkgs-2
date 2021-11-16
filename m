From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ueforth: put derivation inputs on a single line
Date: Tue, 16 Nov 2021 12:03:56 +0000
Message-ID: <146235.patch.e680e4d44041@nixpkgs.nixlore.dev>
In-Reply-To: <146235@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235/commits/e680e4d44041a22a6e60200df9400ed63cc430cf
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
---
 pkgs/development/interpreters/ueforth/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
index 4ccb943ea944..e7cda7b734f9 100644
--- a/pkgs/development/interpreters/ueforth/default.nix
+++ b/pkgs/development/interpreters/ueforth/default.nix
@@ -1,6 +1,4 @@
-{ lib, stdenv, fetchFromGitHub
-, nodejs, python
-}:
+{ lib, stdenv, fetchFromGitHub, nodejs, python }:
 
 stdenv.mkDerivation rec {
   pname = "ueforth";
