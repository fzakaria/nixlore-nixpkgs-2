From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
Date: Sun, 19 Jun 2022 13:30:04 +0000
Message-ID: <178244.patch.4da26e23c143@nixpkgs.nixlore.dev>
In-Reply-To: <178244@nixpkgs.nixlore.dev>
References: <178244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178244/commits/4da26e23c143a07479f19edc7f7687d7cd581a54
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
index f739c05ceae4..0d127d791524 100644
--- a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
+++ b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
    pname = "ocaml-migrate-parsetree";
    version = "2.4.0";
 
-   useDune2 = true;
-
    minimalOCamlVersion = "4.02";
 
    src = fetchurl {
