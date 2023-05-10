From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.findlib: set dontDetectOcamlConflicts to {false,true}
Date: Wed, 10 May 2023 01:46:58 +0000
Message-ID: <230985.patch.cf4250bef000@nixpkgs.nixlore.dev>
In-Reply-To: <230985@nixpkgs.nixlore.dev>
References: <230985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230985/commits/cf4250bef000f8651a45dfadaa791f1a089a28e8
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/findlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index bcadfbc660ad..ac4050d9f283 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       if [[ -n "$conflict" ]]; then
         echo "Conflicting ocaml packages detected";
         echo "$conflict"
-        echo "Set dontDetectOcamlConflicts to false to disable this check."
+        echo "Set dontDetectOcamlConflicts to true to disable this check."
         exit 1
       fi
     }
