From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] comment
Date: Mon, 20 Jun 2022 12:26:05 +0000
Message-ID: <178320.patch.019ef4c6d912@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/019ef4c6d9125ade73764386191b517a9dd613f7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index ee2ad4f3c6da..775a967a0e13 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -25,7 +25,7 @@
 }:
 let
 
-  # maybe this should go in lib/attrs.nix?
+  # Maybe this should go in lib/attrs.nix?
   mapAttrsToConcatStringSep = sep: func: val:
     lib.concatStringsSep sep (lib.mapAttrsToList func val);
 
