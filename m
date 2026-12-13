From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/83] mcp-proxy: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:49 +0000
Message-ID: <601939.patch.fe1758299bc6@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/fe1758299bc65212e1772e1cfef5ee28b1b0543b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Iff52d92e3ccebf08f8fcdc32bbc934ed6a6a6964
---
 pkgs/by-name/mc/mcp-proxy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
index 34039b3e503a..c3afa2daee42 100644
--- a/pkgs/by-name/mc/mcp-proxy/package.nix
+++ b/pkgs/by-name/mc/mcp-proxy/package.nix
@@ -33,7 +33,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     uvicorn
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
