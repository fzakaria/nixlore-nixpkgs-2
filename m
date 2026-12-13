From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/83] github-to-sops: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:44 +0000
Message-ID: <601939.patch.87c738f8b040@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/87c738f8b04028cd0a22f8ffc8da42aa18c482af
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I17a7319fa4940d4a54b24da77e4edb636a6a6964
---
 pkgs/by-name/gi/github-to-sops/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
index 149c397639d5..cfd949e2f086 100644
--- a/pkgs/by-name/gi/github-to-sops/package.nix
+++ b/pkgs/by-name/gi/github-to-sops/package.nix
@@ -35,7 +35,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
