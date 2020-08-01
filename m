From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.4.14 -> 3.4.16
Date: Sat, 01 Aug 2020 16:34:20 +0000
Message-ID: <94458.patch.b1c42c4c2e56@nixpkgs.nixlore.dev>
In-Reply-To: <94458@nixpkgs.nixlore.dev>
References: <94458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94458/commits/b1c42c4c2e562f4c3696af8dc79f50bff9939959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/postfix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index 5b19a801456d..1dff67bcc72d 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -26,11 +26,11 @@ in stdenv.mkDerivation rec {
 
   pname = "postfix";
 
-  version = "3.4.14";
+  version = "3.4.16";
 
   src = fetchurl {
     url = "ftp://ftp.cs.uu.nl/mirror/postfix/postfix-release/official/${pname}-${version}.tar.gz";
-    sha256 = "1s00va2j9h5p8zynljik4f18fxj3chi7s4ag05jc4zxssaakyj03";
+    sha256 = "0x0c3a1g4czhms2g7j25rdrwpjn149gzhbvg2x97ddv722chb23p";
   };
 
   nativeBuildInputs = [ makeWrapper m4 ];
