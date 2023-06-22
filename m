From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] lib/debug: remove unused let bindings
Date: Thu, 22 Jun 2023 23:01:14 +0000
Message-ID: <239259.patch.5c124e9df8ef@nixpkgs.nixlore.dev>
In-Reply-To: <239259@nixpkgs.nixlore.dev>
References: <239259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239259/commits/5c124e9df8efd809ac086dd6f49fa414dc0cdca0
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index a851cd74778c..97e87acccf0e 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -15,22 +15,15 @@
 { lib }:
 let
   inherit (lib)
-    isInt
-    attrNames
     isList
     isAttrs
     substring
-    addErrorContext
     attrValues
     concatLists
-    concatStringsSep
     const
     elem
     generators
-    head
     id
-    isDerivation
-    isFunction
     mapAttrs
     trace;
 in
