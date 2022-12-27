From: "Aryeh Hillman" <aryeh.hillman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ocp-indent Homepage
Date: Tue, 27 Dec 2022 02:18:23 +0000
Message-ID: <207901.patch.676f8330f8de@nixpkgs.nixlore.dev>
In-Reply-To: <207901@nixpkgs.nixlore.dev>
References: <207901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207901/commits/676f8330f8dea592c0c007ef2e5808a673937af3
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Former version points to http://typerex.ocamlpro.com/ocp-indent.html, which does not resolve
---
 pkgs/development/tools/ocaml/ocp-indent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocp-indent/default.nix b/pkgs/development/tools/ocaml/ocp-indent/default.nix
index 29673d99dd0b..b59cc8b3e4e1 100644
--- a/pkgs/development/tools/ocaml/ocp-indent/default.nix
+++ b/pkgs/development/tools/ocaml/ocp-indent/default.nix
@@ -18,7 +18,7 @@ buildDunePackage rec {
   buildInputs = [ cmdliner ];
 
   meta = with lib; {
-    homepage = "http://typerex.ocamlpro.com/ocp-indent.html";
+    homepage = "https://github.com/OCamlPro/ocp-indent";
     description = "A customizable tool to indent OCaml code";
     license = licenses.gpl3;
     maintainers = [ maintainers.jirkamarsik ];
