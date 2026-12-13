From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/83] python3Packages.refgen-detector: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:30 +0000
Message-ID: <601939.patch.c960edc100c3@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/c960edc100c3677f5334f5d37474e5393f481eaa
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I9a769a831fdfb20668d99cd036977bda6a6a6964
---
 pkgs/development/python-modules/refgen-detector/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
index 37cee1c891b5..d00dc5c66d1d 100644
--- a/pkgs/development/python-modules/refgen-detector/default.nix
+++ b/pkgs/development/python-modules/refgen-detector/default.nix
@@ -58,8 +58,6 @@ buildPythonPackage (finalAttrs: {
 
   dontVersionCheck = true;
 
-  doInstallCheck = true;
-
   meta = {
     homepage = "https://github.com/EGA-archive/refgenDetector";
     license = lib.licenses.gpl3Only;
