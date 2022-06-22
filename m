From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add a short alias for cartesianProductOfSets
Date: Wed, 22 Jun 2022 01:27:06 +0000
Message-ID: <178519.patch.7cf59e361675@nixpkgs.nixlore.dev>
In-Reply-To: <178519@nixpkgs.nixlore.dev>
References: <178519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178519/commits/7cf59e361675b28f1bcab471420b3855e5de6967
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 5575e9577029..ca2440fe53fa 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -301,6 +301,8 @@ rec {
       ) listOfAttrs
     ) [{}] (attrNames attrsOfLists);
 
+  /* Alias for `cartesianProductOfSets`. */
+  X = cartesianProductOfSets;
 
   /* Utility function that creates a {name, value} pair as expected by
      builtins.listToAttrs.
