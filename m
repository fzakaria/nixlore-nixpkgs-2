From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/83] copr-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:39 +0000
Message-ID: <601939.patch.31a6a32ff9a2@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/31a6a32ff9a2437f0777a822f3d22e721deb15e3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Iff8dcb9987ef8e1bf1a7f97379484bf66a6a6964
---
 pkgs/by-name/co/copr-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/copr-cli/package.nix b/pkgs/by-name/co/copr-cli/package.nix
index b9a690178e34..8505df563f3a 100644
--- a/pkgs/by-name/co/copr-cli/package.nix
+++ b/pkgs/by-name/co/copr-cli/package.nix
@@ -58,7 +58,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "copr_cli" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Command line interface for the Copr build service";
