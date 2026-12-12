From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rea: 7.0.0 -> 7.1.0
Date: Sat, 12 Dec 2026 20:05:20 +0000
Message-ID: <601512.patch.7186ef7d849d@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/7186ef7d849d94643a90b7c064d144c2e001771c
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200520.Qq35kNhTX-APSaaa-LqjE8D_1miZvdl8A666MeRSX3w@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 2e3497ba0dc73..e960ce2c01b0d 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "rea";
-  version = "7.0.0";
+  version = "7.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "morluto";
     repo = "rea";
     tag = "rea-agents-${finalAttrs.version}";
-    hash = "sha256-+DA+CxBJEP01art536xBq9KLHjry7EulyO2Y1nPtB1k=";
+    hash = "sha256-z2vRwBQ5mYwGiCGNWqPXWOKd2KtoQuRBqfk5CVEopaU=";
   };
 
-  npmDepsHash = "sha256-byW3BYgr6QA34y3ohF+fACw9cmPDImS1JrebCbfT2oA=";
+  npmDepsHash = "sha256-j/9FPLiyrpq2ztrVIsyx3rjGds2c/hygSYfLvmSiyoY=";
 
   npmFlags = [ "--ignore-scripts" ];
 
