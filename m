From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ocaml-recovery-parser: 0.2.2 -> 0.2.4
Date: Sat, 22 Oct 2022 23:13:48 +0000
Message-ID: <197290.patch.94c37b03f30f@nixpkgs.nixlore.dev>
In-Reply-To: <197290@nixpkgs.nixlore.dev>
References: <197290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197290/commits/94c37b03f30fdebec8ef4125b76f94ad3eed2f5f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/ocaml/ocaml-recovery-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index 7998d1e672a4..0aa456ee6cec 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage rec {
   pname = "ocaml-recovery-parser";
-  version = "0.2.2";
+  version = "0.2.4";
 
   minimalOCamlVersion = "4.08";
   useDune2 = true;
@@ -18,7 +18,7 @@ buildDunePackage rec {
     owner = "serokell";
     repo = pname;
     rev = version;
-    sha256 = "qQHvAPNQBbsvlQRh19sz9BtfhhMOp3uPthVozc1fpw8=";
+    sha256 = "gOKvjmlcHDOgsTllj2sPL/qNtW/rlNlEVIrosahNsAQ=";
   };
 
   propagatedBuildInputs = [
