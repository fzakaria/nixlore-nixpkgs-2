From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/83] beangrep: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:34 +0000
Message-ID: <601939.patch.a7d5472dddaa@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/a7d5472dddaa92e6cd0a8e9d84cc9cbcc820472a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0cedc3c98b37766ffb9e873f9383a11f6a6a6964
---
 pkgs/by-name/be/beangrep/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/be/beangrep/package.nix b/pkgs/by-name/be/beangrep/package.nix
index 8ef9b5c36abf..2e4c54fef561 100644
--- a/pkgs/by-name/be/beangrep/package.nix
+++ b/pkgs/by-name/be/beangrep/package.nix
@@ -32,7 +32,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "beangrep"
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
