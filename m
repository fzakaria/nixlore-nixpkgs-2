From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_proton-ge-bin:_GE-Proton11-15_=E2=88=92>_GE-Proton1?= =?utf-8?q?1-16?=
Date: Sun, 13 Dec 2026 23:21:54 +0000
Message-ID: <602115.patch.ae130c8d14ea@nixpkgs.nixlore.dev>
In-Reply-To: <602115@nixpkgs.nixlore.dev>
References: <602115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602115/commits/ae130c8d14eae8ee11215ad90f108f6ef05cd256
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75990a7158153052f8e5459793736fc650d87b6a)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 1f5dd3242dfe..f961dd1d86db 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -15,21 +15,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "GE-Proton";
 
   pname = "proton-ge-bin";
-  version = "GE-Proton11-15";
+  version = "GE-Proton11-16";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-JB9T6eHdrsDPg91IoAdQ9OHpRzGLRj/rSwBkUOF5miw=";
+        hash = "sha256-AIv3wdmorDzC0usW8A2slIDKfGvUGHWm1w0TmFEudWo=";
       };
     };
     "aarch64-linux" = {
       toolName = "${finalAttrs.version}-aarch64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-FyWVntZ8JZmR9nh8byd2zzrd3ZERddn/b8hzBotCBgY=";
+        hash = "sha256-JLr6mfyq0JWr/eWZiEy+mEOjHbwwI2hlUvM2mLJRzis=";
       };
     };
   };
