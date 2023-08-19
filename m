From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacs29: 29.1-rc1 -> 29.1
Date: Sat, 19 Aug 2023 01:53:13 +0000
Message-ID: <250076.patch.eba049ffaf24@nixpkgs.nixlore.dev>
In-Reply-To: <250076@nixpkgs.nixlore.dev>
References: <250076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250076/commits/eba049ffaf24e8e860ab7cb2d5972535765267d9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05d277b11e8b32ce8a05387ea4372716b325fcf1)
---
 pkgs/applications/editors/emacs/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 0f8d130981ef..22ecbe778851 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -66,15 +66,15 @@ in
 
   emacs29 = import ./generic.nix {
     pname = "emacs";
-    version = "29.1-rc1";
+    version = "29.1";
     variant = "mainline";
     src = fetchFromSavannah {
       repo = "emacs";
-      rev = "29.1-rc1";
-      hash = "sha256-p0lBSKsHrFwYTqO5UVIF/PgiqwdhYQE4oUVcPtd+gsU=";
+      rev = "29.1";
+      hash = "sha256-3HDCwtOKvkXwSULf3W7YgTz4GV8zvYnh2RrL28qzGKg=";
     };
 
-    meta = metaFor "mainline" "29.1-rc1" "29.1-rc1";
+    meta = metaFor "mainline" "29.1" "29.1";
   };
 
   emacs28-macport = import ./generic.nix {
