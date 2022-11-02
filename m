From: "Georges Dubus" <georges.dubus@micropsi-industries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustc: removing madjar as maintainer
Date: Wed, 02 Nov 2022 09:51:58 +0000
Message-ID: <199138.patch.2c039bba788e@nixpkgs.nixlore.dev>
In-Reply-To: <199138@nixpkgs.nixlore.dev>
References: <199138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199138/commits/2c039bba788e3415b0da0821c6d5ba895b7f91f3
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index e3c20bebd499..dc67dcfd2a33 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -201,7 +201,7 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.rust-lang.org/";
     description = "A safe, concurrent, practical language";
-    maintainers = with maintainers; [ madjar cstrahan globin havvy ];
+    maintainers = with maintainers; [ cstrahan globin havvy ];
     license = [ licenses.mit licenses.asl20 ];
     platforms = platforms.linux ++ platforms.darwin;
   };
