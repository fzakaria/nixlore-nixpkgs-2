From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add missing removeAttrs builtin
Date: Thu, 20 Apr 2023 18:59:06 +0000
Message-ID: <227316.patch.c4b233304e52@nixpkgs.nixlore.dev>
In-Reply-To: <227316@nixpkgs.nixlore.dev>
References: <227316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227316/commits/c4b233304e52c3fd017b0cb298c0abf30591b5f7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm expecting all the builtins.* functions to be available in lib.*

(cherry picked from commit ad0b21fbbcb90b8539959eacf153c0db6f6033f3)
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8b5c0ef4cea6..a8b0d79119c5 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -9,7 +9,7 @@ let
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr;
+  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs;
 
 
   /* Return an attribute from nested attribute sets.
