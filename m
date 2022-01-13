From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] fixup! ocamlPackages.ocaml-recovery-parser: init at 0.2.2
Date: Thu, 13 Jan 2022 15:45:34 +0000
Message-ID: <154901.patch.d44ba14495f3@nixpkgs.nixlore.dev>
In-Reply-To: <154901@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901/commits/d44ba14495f3e8771a71408b05851a56921994d4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index 338c2d0f8892..619d0ded7b32 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -10,6 +10,7 @@ buildDunePackage rec {
   pname = "ocaml-recovery-parser";
   version = "0.2.2";
 
+  minimalOCamlVersion = "4.08";
   useDune2 = true;
 
   src = fetchFromGitHub {
@@ -19,7 +20,7 @@ buildDunePackage rec {
     sha256 = "qQHvAPNQBbsvlQRh19sz9BtfhhMOp3uPthVozc1fpw8=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     fix
     menhirLib
     menhirSdk
