From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_proton-ge-bin:_GE-Proton11-14_=E2=88=92>_GE-Proton1?= =?utf-8?q?1-15?=
Date: Sun, 13 Dec 2026 23:21:53 +0000
Message-ID: <602115.patch.ee67a3c4bc90@nixpkgs.nixlore.dev>
In-Reply-To: <602115@nixpkgs.nixlore.dev>
References: <602115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602115/commits/ee67a3c4bc90ca3a50b56c0c144904e82c8493f1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e40f26fc555228d3c699edd78e998994c33fe31)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 1e02e6dc9149..1f5dd3242dfe 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -15,21 +15,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "GE-Proton";
 
   pname = "proton-ge-bin";
-  version = "GE-Proton11-14";
+  version = "GE-Proton11-15";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-Bru3l0AqrvDl+XYC1dYhmy5XqKP49yFjWVJwZzel60Q=";
+        hash = "sha256-JB9T6eHdrsDPg91IoAdQ9OHpRzGLRj/rSwBkUOF5miw=";
       };
     };
     "aarch64-linux" = {
       toolName = "${finalAttrs.version}-aarch64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-n51sElFtNZQRJOpWdH1jpg+H0Wq7Q6TjCtg1wl3a44Y=";
+        hash = "sha256-FyWVntZ8JZmR9nh8byd2zzrd3ZERddn/b8hzBotCBgY=";
       };
     };
   };
