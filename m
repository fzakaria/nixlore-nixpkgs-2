From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/83] python3Packages.python-novaclient: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:26 +0000
Message-ID: <601939.patch.56f21e9d3127@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/56f21e9d312768e33c938097e987bf04d4bc2d63
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Icf0acf33a7f4fc38bff0802d211d181f6a6a6964
---
 pkgs/development/python-modules/python-novaclient/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
index cc50c2f56bf8..36efde3bc64a 100644
--- a/pkgs/development/python-modules/python-novaclient/default.nix
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -89,7 +89,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   pythonImportsCheck = [
     "novaclient"
