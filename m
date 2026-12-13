From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/83] menumaker: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:55 +0000
Message-ID: <601939.patch.082424945477@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/0824249454773561f54c65f020888fc270842021
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7e397dc0cb64c758650a6ed2ffa7ec006a6a6964
---
 pkgs/by-name/me/menumaker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/menumaker/package.nix b/pkgs/by-name/me/menumaker/package.nix
index c150410c8e3b..9290ce267867 100644
--- a/pkgs/by-name/me/menumaker/package.nix
+++ b/pkgs/by-name/me/menumaker/package.nix
@@ -17,7 +17,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = false;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Heuristics-driven menu generator for several window managers";
