From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] proton-ge-bin: GE-Proton11-12 -> GE-Proton11-14
Date: Sun, 13 Dec 2026 23:21:52 +0000
Message-ID: <602115.patch.c0859fb1555a@nixpkgs.nixlore.dev>
In-Reply-To: <602115@nixpkgs.nixlore.dev>
References: <602115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602115/commits/c0859fb1555a1d8d5d60c1d5d2eacd3ae6522175
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 780f28337054a04ce88e2486efe87dd1abbd4aad)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index ef84737f4f90..1e02e6dc9149 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -15,21 +15,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "GE-Proton";
 
   pname = "proton-ge-bin";
-  version = "GE-Proton11-12";
+  version = "GE-Proton11-14";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-i20g9lDz7bR0SXWmvHZHztN4m8AHkcD0/OVGSC4ZzI8=";
+        hash = "sha256-Bru3l0AqrvDl+XYC1dYhmy5XqKP49yFjWVJwZzel60Q=";
       };
     };
     "aarch64-linux" = {
       toolName = "${finalAttrs.version}-aarch64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-0+ChUSgJa1IUl4yUIYAxP6hbY1oY48zzJYZkAcQZ/0Q=";
+        hash = "sha256-n51sElFtNZQRJOpWdH1jpg+H0Wq7Q6TjCtg1wl3a44Y=";
       };
     };
   };
