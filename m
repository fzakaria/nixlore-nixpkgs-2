From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/83] pwneye: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:36 +0000
Message-ID: <601939.patch.784e25497d3c@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/784e25497d3cdc570996b8056a0b51910ba8d110
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I18f92a888879d29b454784cf934796eb6a6a6964
---
 pkgs/by-name/pw/pwneye/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwneye/package.nix b/pkgs/by-name/pw/pwneye/package.nix
index 942afdfbc954..3ce7fc7875ab 100644
--- a/pkgs/by-name/pw/pwneye/package.nix
+++ b/pkgs/by-name/pw/pwneye/package.nix
@@ -50,8 +50,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   pythonImportsCheck = [ "pwneye" ];
 
   passthru.updateScript = nix-update-script { };
