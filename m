From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.4.13 -> 3.4.14
Date: Mon, 29 Jun 2020 15:48:10 +0000
Message-ID: <91772.patch.936f2ff50c41@nixpkgs.nixlore.dev>
In-Reply-To: <91772@nixpkgs.nixlore.dev>
References: <91772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91772/commits/936f2ff50c419c72ee4cf3ac9d57ec395c383dba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/postfix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index 98eee073ddb6..5b19a801456d 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -26,11 +26,11 @@ in stdenv.mkDerivation rec {
 
   pname = "postfix";
 
-  version = "3.4.13";
+  version = "3.4.14";
 
   src = fetchurl {
     url = "ftp://ftp.cs.uu.nl/mirror/postfix/postfix-release/official/${pname}-${version}.tar.gz";
-    sha256 = "1sg7bbfr44bk3pg4n6rbq5bnc4b9v6c9kx2pc7vdm2gzfv0qnxrr";
+    sha256 = "1s00va2j9h5p8zynljik4f18fxj3chi7s4ag05jc4zxssaakyj03";
   };
 
   nativeBuildInputs = [ makeWrapper m4 ];
