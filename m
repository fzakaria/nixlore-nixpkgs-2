From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocaml-vdom: turn js_of_ocaml-compiler into a propagatedBuildInput
Date: Sat, 20 Aug 2022 17:45:21 +0000
Message-ID: <187622.patch.2c19a80ee118@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622/commits/2c19a80ee11832e6d66300448744589cac3ac7a6
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-vdom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
index 67bbf4632caa..6ae36252aa08 100644
--- a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
@@ -12,11 +12,11 @@ buildDunePackage rec {
   };
 
   buildInputs = [
-    js_of_ocaml-compiler
     gen_js_api
   ];
 
   propagatedBuildInputs = [
+    js_of_ocaml-compiler
     ojs
   ];
 
