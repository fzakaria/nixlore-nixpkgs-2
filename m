From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gforth: use pname
Date: Tue, 16 Nov 2021 11:54:27 +0000
Message-ID: <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
In-Reply-To: <146234@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234/commits/3b050bd9c3a972cf090211a0767dded75ab9a572
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gforth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
index d184ec3748f7..3b60d9fb179f 100644
--- a/pkgs/development/compilers/gforth/default.nix
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -7,7 +7,7 @@ let
   bootForth = callPackage ./boot-forth.nix { };
 in stdenv.mkDerivation rec {
 
-  name = "gforth-${version}";
+  pname = "gforth";
   version = "0.7.9_20220127";
 
   src = fetchFromGitHub {
