From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/83] python3Packages.aodhclient: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:16 +0000
Message-ID: <601939.patch.259309bf1295@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/259309bf1295da116c86328bd8ef0d80ca754ce3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia9406492d12f7d46cc14de805f7a95826a6a6964
---
 pkgs/development/python-modules/aodhclient/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/aodhclient/default.nix b/pkgs/development/python-modules/aodhclient/default.nix
index bddfaa622598..56542cebf08e 100644
--- a/pkgs/development/python-modules/aodhclient/default.nix
+++ b/pkgs/development/python-modules/aodhclient/default.nix
@@ -81,7 +81,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   pythonImportsCheck = [
     "aodhclient"
