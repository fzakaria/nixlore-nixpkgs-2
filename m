From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/83] lexy: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:51 +0000
Message-ID: <601939.patch.98eda11347fa@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/98eda11347fa44d6935b7908b918a5741cd40445
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I578031db8b5693017c07523c048650286a6a6964
---
 pkgs/by-name/le/lexy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/le/lexy/package.nix b/pkgs/by-name/le/lexy/package.nix
index ddebb13409e1..1a7ccd78f486 100644
--- a/pkgs/by-name/le/lexy/package.nix
+++ b/pkgs/by-name/le/lexy/package.nix
@@ -43,7 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
   versionCheckProgramArg = "--version";
 
   passthru.updateScript = nix-update-script { };
