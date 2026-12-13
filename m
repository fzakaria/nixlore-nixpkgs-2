From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/83] bitbake-setup: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:35 +0000
Message-ID: <601939.patch.63cf417608e4@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/63cf417608e4551fd88b64f7441349f591be1db2
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0d77c5cb85e94475004b7891573850b06a6a6964
---
 pkgs/by-name/bi/bitbake-setup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitbake-setup/package.nix b/pkgs/by-name/bi/bitbake-setup/package.nix
index aa2a9d47df4b..0c2eb50804e4 100644
--- a/pkgs/by-name/bi/bitbake-setup/package.nix
+++ b/pkgs/by-name/bi/bitbake-setup/package.nix
@@ -33,7 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   versionCheckProgramArg = "--version";
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
