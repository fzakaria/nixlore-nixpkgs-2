From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/coq-modules/multinomials/default.nix
Date: Mon, 08 Mar 2021 16:55:54 +0000
Message-ID: <115427.patch.393ee420a10d@nixpkgs.nixlore.dev>
In-Reply-To: <115427@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427/commits/393ee420a10dda83b3914c7a2de42a095e32ef7e
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/multinomials/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index d8d19c08afcb..65446ff9830e 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -38,4 +38,4 @@ with lib; mkCoqDerivation {
     license = licenses.cecill-c;
   };
 }
-// optionalAttrs (args?useDune2) { inherit usedDune2; }
+// optionalAttrs (args?useDune2) { inherit useDune2; }
