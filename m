From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/83] invoice2data: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:47 +0000
Message-ID: <601939.patch.e47a7791d1ce@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e47a7791d1ce36c6f06708d131f1ae7932f39ddd
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I2d3138be1051835de2ce7e58799537a56a6a6964
---
 pkgs/by-name/in/invoice2data/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/invoice2data/package.nix b/pkgs/by-name/in/invoice2data/package.nix
index 8bea63632449..14831dcefceb 100644
--- a/pkgs/by-name/in/invoice2data/package.nix
+++ b/pkgs/by-name/in/invoice2data/package.nix
@@ -50,7 +50,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   pythonImportsCheck = [
     "invoice2data"
