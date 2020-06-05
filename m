From: "davlum" <david.lum91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/development/compilers/idris2/default.nix
Date: Fri, 05 Jun 2020 16:11:39 +0000
Message-ID: <89548.patch.92a0692db84e@nixpkgs.nixlore.dev>
In-Reply-To: <89548@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548/commits/92a0692db84e84536550cd49e16a719beecdba29
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/compilers/idris2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 98780550e1dd..6926a26c3185 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A purely functional programming language with first class types";
-    homepage = https://github.com/idris-lang/Idris2;
+    homepage = "https://github.com/idris-lang/Idris2";
     license = stdenv.lib.licenses.bsd3;
     maintainers = with stdenv.lib.maintainers; [ wchresta ];
     platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
