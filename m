From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.apron: set strictDeps = false to fix install failure
Date: Thu, 03 Mar 2022 13:54:06 +0000
Message-ID: <162628.patch.c02accbe3a88@nixpkgs.nixlore.dev>
In-Reply-To: <162628@nixpkgs.nixlore.dev>
References: <162628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162628/commits/c02accbe3a885d737600d72116674ea18f70e158
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/apron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
index 9a072482d328..bfef3d5b6c66 100644
--- a/pkgs/development/ocaml-modules/apron/default.nix
+++ b/pkgs/development/ocaml-modules/apron/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gmp mpfr ppl camlidl ];
   propagatedBuildInputs = [ mlgmpidl ];
 
-  strictDeps = true;
+  strictDeps = false;
 
   outputs = [ "out" "bin" "dev" ];
 
