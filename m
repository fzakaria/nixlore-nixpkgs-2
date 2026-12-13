From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/83] python3Packages.python-ly: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:25 +0000
Message-ID: <601939.patch.e7058e3bd1a9@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e7058e3bd1a962f9cb60001f5566adcf71393b94
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I14f97a10b9dbc9c397d713a1d658bc336a6a6964
---
 pkgs/development/python-modules/python-ly/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
index 8db4aa8b47d5..075ab290bc22 100644
--- a/pkgs/development/python-modules/python-ly/default.nix
+++ b/pkgs/development/python-modules/python-ly/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
