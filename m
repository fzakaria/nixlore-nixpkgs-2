From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] Use lib.filesystem.pathType instead lib.sources.pathType
Date: Sat, 25 Mar 2023 01:13:51 +0000
Message-ID: <222981.patch.0e939bf87a0a@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/0e939bf87a0a922b8357e95497f0b7da013dd093
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 83a8489f3e16..b835faafade1 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -47,7 +47,7 @@ let
     attrValues
     ;
 
-  inherit (lib.sources)
+  inherit (lib.filesystem)
     pathType
     ;
 
