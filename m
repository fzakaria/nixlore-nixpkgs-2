From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/83] dep-scan: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:40 +0000
Message-ID: <601939.patch.191b7d096e35@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/191b7d096e35837aceff15e6864ad37c0e1a6b41
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6784f3850b5ab7e34182508bd8d012966a6a6964
---
 pkgs/by-name/de/dep-scan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 81512ad4db9f..61a8b6406119 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -62,7 +62,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
   versionCheckProgramArg = "--version";
   versionCheckKeepEnvironment = [ "HOME" ];
-  doInstallCheck = true;
 
   pythonImportsCheck = [ "depscan" ];
 
