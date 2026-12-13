From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.1.20261201 -> 18.1.20261211
Date: Sun, 13 Dec 2026 13:07:23 +0000
Message-ID: <601845.patch.69174c30b498@nixpkgs.nixlore.dev>
In-Reply-To: <601845@nixpkgs.nixlore.dev>
References: <601845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601845/commits/69174c30b4984decbf5eea79820687f330d57e2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 10bc916837f5..c3a8cee1c4d1 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.1.20261201";
+  version = "18.1.20261211";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-AbNqUCGDx8rF/umlZ1+G42pE6L0XyCj60KkBocxngCc=";
+      hash = "sha256-iV5oLJoEo0ozbfLV8WZTXSHje9oGRNaoLFeF7S4V3cM=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
