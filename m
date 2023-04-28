From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <maxime.denes@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.menhir: 20220210 -> 20230428
Date: Fri, 28 Apr 2023 11:42:34 +0000
Message-ID: <228722.patch.901d1d95453e@nixpkgs.nixlore.dev>
In-Reply-To: <228722@nixpkgs.nixlore.dev>
References: <228722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228722/commits/901d1d95453ed2076fd1a2a3a01f40c2464def08
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index e351ee7e631a..f916f9ec85ab 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -2,14 +2,14 @@
 
 buildDunePackage rec {
   pname = "menhirLib";
-  version = "20220210";
+  version = "20230428";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "fpottier";
     repo = "menhir";
     rev = version;
-    sha256 = "sha256:0f31isr3cyiishflz6qr4xc3gp9xwf32r3vxdvm5wnr2my1fnn1n";
+    sha256 = "sha256-8Hl9JNKqwD0502PdV/Y/tOq9p3ZOXCZ2fvLtndG8wm8=";
   };
 
   meta = with lib; {
