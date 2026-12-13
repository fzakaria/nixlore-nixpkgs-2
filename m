From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/83] python3Packages.ttconv: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:39 +0000
Message-ID: <601939.patch.e3913a368931@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e3913a368931dccc4d11c4be3d52eb17d9d00477
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I393fe7a34c78fbe4fc48be25ad2d7fde6a6a6964
---
 pkgs/development/python-modules/ttconv/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ttconv/default.nix b/pkgs/development/python-modules/ttconv/default.nix
index 0957d63f5a1f..c14987f5231c 100644
--- a/pkgs/development/python-modules/ttconv/default.nix
+++ b/pkgs/development/python-modules/ttconv/default.nix
@@ -21,7 +21,6 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "ttconv" ];
 
   # No version is embedded, but we still check if the executable can run
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
 
