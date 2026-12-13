From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/83] catt: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:36 +0000
Message-ID: <601939.patch.f243cec80109@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/f243cec801097845d3b5d470d4aeff09d9c7be4a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I63daea829efc162076305001a6f3e72e6a6a6964
---
 pkgs/by-name/ca/catt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/catt/package.nix b/pkgs/by-name/ca/catt/package.nix
index 88bff35b1931..8b8e3e0f9e4f 100644
--- a/pkgs/by-name/ca/catt/package.nix
+++ b/pkgs/by-name/ca/catt/package.nix
@@ -42,7 +42,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   pythonImportsCheck = [
     "catt"
