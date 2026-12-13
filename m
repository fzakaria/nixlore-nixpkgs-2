From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/83] openhack: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:15 +0000
Message-ID: <601939.patch.5185cfaf070d@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/5185cfaf070db733ccf9d0ce40248739ea7c3556
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I44b0e2433a382840bc5a106f30f656366a6a6964
---
 pkgs/by-name/op/openhack/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openhack/package.nix b/pkgs/by-name/op/openhack/package.nix
index 5dfd23855f57..0e02441a013d 100644
--- a/pkgs/by-name/op/openhack/package.nix
+++ b/pkgs/by-name/op/openhack/package.nix
@@ -43,8 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   pythonImportsCheck = [ "openhack" ];
 
   passthru.updateScript = nix-update-script { };
