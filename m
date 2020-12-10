From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] octave: inherit features enabled in passthru
Date: Thu, 10 Dec 2020 19:38:29 +0000
Message-ID: <106586.patch.421e81780c7e@nixpkgs.nixlore.dev>
In-Reply-To: <106586@nixpkgs.nixlore.dev>
References: <106586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106586/commits/421e81780c7e68b119e6a344a7c412b74d4e75d4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 7fd66dc42751..526497696409 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -193,6 +193,7 @@ in mkDerivation rec {
     arpack = arpack';
     suitesparse = suitesparse';
     inherit python;
+    inherit enableQt enableJIT enableReadline enableJava;
   };
 
   meta = {
