From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/83] user-scanner: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:51 +0000
Message-ID: <601939.patch.03afd48b6dca@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/03afd48b6dca15baa2553cf7a62b5c0b38e877da
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie7d9e18dff59989feece31527efd054f6a6a6964
---
 pkgs/by-name/us/user-scanner/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/us/user-scanner/package.nix b/pkgs/by-name/us/user-scanner/package.nix
index b2fd0c9ee360..12810e464c76 100644
--- a/pkgs/by-name/us/user-scanner/package.nix
+++ b/pkgs/by-name/us/user-scanner/package.nix
@@ -40,8 +40,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   pythonImportsCheck = [ "user_scanner" ];
 
   passthru.updateScript = nix-update-script { };
