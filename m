From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: remove unused inherit
Date: Fri, 26 Nov 2021 00:09:51 +0000
Message-ID: <147439.patch.59d9f1a8e6e2@nixpkgs.nixlore.dev>
In-Reply-To: <147439@nixpkgs.nixlore.dev>
References: <147439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147439/commits/59d9f1a8e6e2986d3c2fa64d37d670f13024d0eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 812521ce6d1c..c2b5d217c05a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -9,7 +9,7 @@ let
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr;
+  inherit (builtins) attrNames listToAttrs isAttrs getAttr;
 
 
   /* Return an attribute from nested attribute sets.
