From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/factor-lang/factor98.nix
Date: Fri, 26 Nov 2021 12:42:31 +0000
Message-ID: <147496.patch.f97b23af75be@nixpkgs.nixlore.dev>
In-Reply-To: <147496@nixpkgs.nixlore.dev>
References: <147496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147496/commits/f97b23af75be0debabdde07f73eb936312f8a8e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/development/compilers/factor-lang/factor98.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
index 85459d2223af..d2635f3f22f2 100644
--- a/pkgs/development/compilers/factor-lang/factor98.nix
+++ b/pkgs/development/compilers/factor-lang/factor98.nix
@@ -196,7 +196,7 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    homepage = "http://factorcode.org";
+    homepage = "https://factorcode.org/";
     license = licenses.bsd2;
     description = "A concatenative, stack-based programming language";
     maintainers = with maintainers; [ vrthra spacefrogg ];
