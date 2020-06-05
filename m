From: "davlum" <david.lum91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/development/compilers/idris2/default.nix
Date: Fri, 05 Jun 2020 16:11:40 +0000
Message-ID: <89548.patch.10a7e998e7df@nixpkgs.nixlore.dev>
In-Reply-To: <89548@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548/commits/10a7e998e7dfb2b5b07ea580f22057d8f0f4bf57
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/compilers/idris2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 6926a26c3185..fe74c705e3c6 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/idris-lang/Idris2";
     license = stdenv.lib.licenses.bsd3;
     maintainers = with stdenv.lib.maintainers; [ wchresta ];
-    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
+    inherit (chez.meta) platforms;
   };
 }
