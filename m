From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.lists.foldl': Remove fallback
Date: Thu, 21 Sep 2023 17:38:29 +0000
Message-ID: <256544.patch.7a0b5c36c943@nixpkgs.nixlore.dev>
In-Reply-To: <256544@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544/commits/7a0b5c36c943f4f257c93f3c3e7fed22ffe2d67c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3, the minimum Nix version supported by Nixpkgs, has
`builtins.foldl'` already.
---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 0800aeb65451..4a13550ca9ea 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -94,7 +94,7 @@ rec {
 
      Type: foldl' :: (b -> a -> b) -> b -> [a] -> b
   */
-  foldl' = builtins.foldl' or foldl;
+  foldl' = builtins.foldl';
 
   /* Map with index starting from 0
 
