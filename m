From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/83] evil-winrm-py: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:35 +0000
Message-ID: <601939.patch.9c4ddc6cdaef@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/9c4ddc6cdaefe736bb3e61ea134ed89653db1ef6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I2739c69babe5e7e69259154bd7d9f7656a6a6964
---
 pkgs/by-name/ev/evil-winrm-py/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
index 4eb8e297b66d..cb99e4872c34 100644
--- a/pkgs/by-name/ev/evil-winrm-py/package.nix
+++ b/pkgs/by-name/ev/evil-winrm-py/package.nix
@@ -43,7 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = lib.optionals enableKerberos [ libkrb5 ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
