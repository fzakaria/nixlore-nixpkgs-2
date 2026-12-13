From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/83] commitizen: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:38 +0000
Message-ID: <601939.patch.dea094feedd2@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/dea094feedd294a627fca5ae22dac9026ae504d6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I9c85d24ba03cf02bd72bb47a0812a05a6a6a6964
---
 pkgs/by-name/co/commitizen/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..02526b398acc 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -97,7 +97,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
   versionCheckProgramArg = "version";
 
   passthru = {
