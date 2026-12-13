From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/83] xsstrike: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:21 +0000
Message-ID: <601939.patch.cbf3f9791ffb@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/cbf3f9791ffb3c11e70ae19d2f61161c4f3609a3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia6d7e260d45e6ccd19d6e52c2764fe976a6a6964
---
 pkgs/by-name/xs/xsstrike/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
index faa0c49839d6..c27cd1fb5599 100644
--- a/pkgs/by-name/xs/xsstrike/package.nix
+++ b/pkgs/by-name/xs/xsstrike/package.nix
@@ -51,8 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   versionCheckProgramArg = [ "-h" ];
 
   passthru.updateScript = nix-update-script { };
