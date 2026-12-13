From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/83] python3Packages.python-heatclient: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:24 +0000
Message-ID: <601939.patch.5143870cc428@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/5143870cc428437e447198fd8a3aa17ff2449750
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I61619e80115e77ee6c971bce3be5a0c66a6a6964
---
 pkgs/development/python-modules/python-heatclient/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index 2ee9abfc2dd9..6347daa15a44 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -121,7 +121,6 @@ buildPythonPackage (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  doInstallCheck = true;
 
   meta = {
     description = "OpenStack Heat Client and bindings";
