From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/83] python3Packages.apksigcopier: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:17 +0000
Message-ID: <601939.patch.ecab3336cf05@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/ecab3336cf05e554912b12db73a622d4a100924b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6ad5d17229f853220b0b9177c0cc50486a6a6964
---
 pkgs/development/python-modules/apksigcopier/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/apksigcopier/default.nix b/pkgs/development/python-modules/apksigcopier/default.nix
index 9f645a0939ae..0ccece4d1055 100644
--- a/pkgs/development/python-modules/apksigcopier/default.nix
+++ b/pkgs/development/python-modules/apksigcopier/default.nix
@@ -56,7 +56,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
 
   meta = {
     description = "Copy/extract/patch android apk signatures & compare APKs";
