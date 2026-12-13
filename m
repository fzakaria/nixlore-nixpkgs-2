From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-machines: 360 -> 361
Date: Sun, 13 Dec 2026 16:08:01 +0000
Message-ID: <601910.patch.cac585a4b3e7@nixpkgs.nixlore.dev>
In-Reply-To: <601910@nixpkgs.nixlore.dev>
References: <601910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601910/commits/cac585a4b3e77596f0b6dbe8a2d678257082063b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-machines/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-machines/package.nix b/pkgs/by-name/co/cockpit-machines/package.nix
index 9a43a3e230e7..7671e5e5de0b 100644
--- a/pkgs/by-name/co/cockpit-machines/package.nix
+++ b/pkgs/by-name/co/cockpit-machines/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit-machines";
-  version = "360";
+  version = "361";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit-machines";
     tag = finalAttrs.version;
-    hash = "sha256-QshAfex10nnj95dZ8VBtTZDEFE+JwCKm5kdngAlsScs=";
+    hash = "sha256-jU8ZYk+jKprd2O5DZiMILI+Gn8RAbTSNh+ZSFe741tE=";
 
     fetchSubmodules = true;
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";
