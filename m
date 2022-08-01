From: "Ben Kelly" <31394095+bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/68] ocamlPackages.git-mirage: Remove unneccassary propagatedBuildInputs
Date: Mon, 01 Aug 2022 01:26:52 +0000
Message-ID: <184394.patch.fe92ebe994a5@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/fe92ebe994a5b8280d26c23fb8375f78cf8b86f9
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gytis Ivaskevicius <gytis02.21@gmail.com>
---
 pkgs/development/ocaml-modules/git/mirage.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
index 0b7cd6ae7337..562518aebb25 100644
--- a/pkgs/development/ocaml-modules/git/mirage.nix
+++ b/pkgs/development/ocaml-modules/git/mirage.nix
@@ -18,9 +18,6 @@ buildDunePackage {
 
   ];
 
-  propagatedBuildInputs = [
-  ];
-
   checkInputs = [
     alcotest alcotest-lwt ke bigstringaf cstruct logs
   ];
