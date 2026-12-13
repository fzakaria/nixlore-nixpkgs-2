From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/83] nbcat: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:57 +0000
Message-ID: <601939.patch.d8b7ccaf83c6@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d8b7ccaf83c68c94bf3557df5a1a0891b374aa6f
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Icf3066d9a326a0becba61687328798166a6a6964
---
 pkgs/by-name/nb/nbcat/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbcat/package.nix b/pkgs/by-name/nb/nbcat/package.nix
index 3d0781e18838..101137d6c9b9 100644
--- a/pkgs/by-name/nb/nbcat/package.nix
+++ b/pkgs/by-name/nb/nbcat/package.nix
@@ -30,7 +30,6 @@ python3Packages.buildPythonPackage rec {
     textual-image
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
