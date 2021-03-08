From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/coq-modules/multinomials/default.nix
Date: Mon, 08 Mar 2021 16:55:55 +0000
Message-ID: <115427.patch.97be2fe4e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <115427@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427/commits/97be2fe4e5fe29d6b7ea6873b5899eb9c7a8e9a6
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/multinomials/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index 65446ff9830e..dfa6a63571fd 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -1,5 +1,5 @@
 { coq, mkCoqDerivation, mathcomp, mathcomp-finmap, mathcomp-bigenough,
-  lib, version ? null, useDune ? false }@args:
+  lib, version ? null, useDune2 ? false }@args:
 with lib; mkCoqDerivation {
 
   namePrefix = [ "coq" "mathcomp" ];
