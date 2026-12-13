From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/83] octodns: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:50 +0000
Message-ID: <601939.patch.58dd7b028a6d@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/58dd7b028a6d2b25f1a3a9cd70b42a18b07c29de
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I075321c6757d55ac0a7a1c89e0b0b1586a6a6964
---
 pkgs/by-name/oc/octodns/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index c6ca033cc1dd..48bb61d067b5 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -51,7 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "octodns" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   passthru = {
     providers = lib.recurseIntoAttrs (
