From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factor-lang: quote url
Date: Fri, 26 Nov 2021 12:42:30 +0000
Message-ID: <147496.patch.ed5437b8a361@nixpkgs.nixlore.dev>
In-Reply-To: <147496@nixpkgs.nixlore.dev>
References: <147496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147496/commits/ed5437b8a361724ae0a848c13235565d2d214dbe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/factor-lang/factor98.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
index c4a9a075fdf6..85459d2223af 100644
--- a/pkgs/development/compilers/factor-lang/factor98.nix
+++ b/pkgs/development/compilers/factor-lang/factor98.nix
@@ -196,7 +196,7 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    homepage = http://factorcode.org;
+    homepage = "http://factorcode.org";
     license = licenses.bsd2;
     description = "A concatenative, stack-based programming language";
     maintainers = with maintainers; [ vrthra spacefrogg ];
