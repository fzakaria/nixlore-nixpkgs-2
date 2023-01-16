From: "Jade" <jade@witchof.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xivlauncher: 1.0.2 -> 1.0.3
Date: Mon, 16 Jan 2023 05:02:40 +0000
Message-ID: <211029.patch.6e6f2f0672e5@nixpkgs.nixlore.dev>
In-Reply-To: <211029@nixpkgs.nixlore.dev>
References: <211029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211029/commits/6e6f2f0672e5652c47f8559e8f404918d9a9583c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a55b415ba096a05d48cd17911ec18e5b1711753)
---
 pkgs/games/xivlauncher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index 0bd586d458c2..7a76eebcd8c9 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -3,7 +3,7 @@
 , useSteamRun ? true }:
 
 let
-  rev = "1.0.2";
+  rev = "1.0.3";
 in
   buildDotnetModule rec {
     pname = "XIVLauncher";
@@ -13,7 +13,7 @@ in
       owner = "goatcorp";
       repo = "XIVLauncher.Core";
       inherit rev;
-      sha256 = "DlSMxIbgzL5cy+A5nm7ZaA2A0TdINtq2GHW27uxORKI=";
+      hash = "sha256-aQVfW6Ef8X6L6hBEOCY/Py5tEyorXqtOO3v70mD7efA=";
       fetchSubmodules = true;
     };
 
