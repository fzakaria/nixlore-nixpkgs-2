From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/ocaml-modules/odoc/default.nix
Date: Sun, 17 Jul 2022 19:58:02 +0000
Message-ID: <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
In-Reply-To: <181884@nixpkgs.nixlore.dev>
References: <181884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181884/commits/d4b86aa95654413bd7cfe101cc3a9d9d9a050c6c
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
index 0b78f46a0983..3e25ba37fd1a 100644
--- a/pkgs/development/ocaml-modules/odoc/default.nix
+++ b/pkgs/development/ocaml-modules/odoc/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchurl, buildDunePackage, ocaml
 , astring, cmdliner, cppo, fpath, result, tyxml
-, markup, alcotest, yojson, sexplib0, jq
+, markup, yojson, sexplib0, jq
 , odoc-parser, ppx_expect, bash, fmt
 }:
 
