From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Remove unused checkInputs
Date: Wed, 07 Jul 2021 09:16:23 +0000
Message-ID: <129522.patch.f1f14d584f98@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/f1f14d584f98db736a9e9662de63b7bb44597fe3
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/resto/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/resto/default.nix b/pkgs/development/ocaml-modules/resto/default.nix
index 5c1e233b459c..c64ae741e2c7 100644
--- a/pkgs/development/ocaml-modules/resto/default.nix
+++ b/pkgs/development/ocaml-modules/resto/default.nix
@@ -16,14 +16,6 @@ buildDunePackage rec {
     uri
   ];
 
-  checkInputs = [
-    json-data-encoding
-    json-data-encoding-bson
-    ezjsonm
-    lwt
-    # resto-directory
-  ];
-
   # resto has infinite recursion in their tests
   doCheck = false;
 
