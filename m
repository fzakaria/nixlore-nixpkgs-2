From: "Andrew Valencik" <andrew.valencik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris2: 0.2.0 -> 0.2.1
Date: Mon, 17 Aug 2020 02:43:52 +0000
Message-ID: <95640.patch.39cd8e3b91c4@nixpkgs.nixlore.dev>
In-Reply-To: <95640@nixpkgs.nixlore.dev>
References: <95640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95640/commits/39cd8e3b91c4f5d43eeea1167a254947beddf0b1
X-GitHub-Login: valencik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index d2a071b61ddf..f0785aead848 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -5,13 +5,13 @@
 # Uses scheme to bootstrap the build of idris2
 stdenv.mkDerivation rec {
   name = "idris2";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "idris-lang";
     repo = "Idris2";
     rev = "v${version}";
-    sha256 = "153z6zgb90kglw8rspk8ph5gh5nkplhi27mxai6yqbbjs2glx5d4";
+    sha256 = "044slgl2pwvj939kz3z92n6l182plc5fzng1n4z4k6bg11msqq14";
   };
 
   strictDeps = true;
