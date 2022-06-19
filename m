From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/ocaml/utop/default.nix
Date: Sun, 19 Jun 2022 13:38:31 +0000
Message-ID: <178245.patch.1a278d4ab637@nixpkgs.nixlore.dev>
In-Reply-To: <178245@nixpkgs.nixlore.dev>
References: <178245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178245/commits/1a278d4ab637c1e7c3eed6c2a4c28387fd62aa6b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/utop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index fef094b59cc6..195ae47a1634 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -6,8 +6,6 @@ buildDunePackage rec {
   pname = "utop";
   version = "2.9.2";
 
-  useDune2 = true;
-
   minimalOCamlVersion = "4.03";
 
   src = fetchurl {
