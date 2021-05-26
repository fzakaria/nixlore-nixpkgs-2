From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] ocamlPackages.ocamlbuild: remove unnecessary createFindlibDestdir
Date: Wed, 26 May 2021 14:47:55 +0000
Message-ID: <124504.patch.3a3f31ff9cea@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/3a3f31ff9cea14aea7c27de83ccd15cc7be13d53
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocamlbuild/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index 926838ede545..22a22932801f 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
     sha256 = "1hb5mcdz4wv7sh1pj7dq9q4fgz5h3zg7frpiya6s8zd3ypwzq0kh";
   };
 
-  createFindlibDestdir = true;
-
   buildInputs = [ ocaml findlib ];
 
   configurePhase = ''
