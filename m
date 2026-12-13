From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/83] pyscan: enable version check
Date: Sun, 13 Dec 2026 17:30:03 +0000
Message-ID: <601939.patch.a406a9d0fd46@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/a406a9d0fd466ad6f33b3ce48d27791f4b3e3dad
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ib180881ab2ece645bf2f953d256f5ff26a6a6964
---
 pkgs/by-name/py/pyscan/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/py/pyscan/package.nix b/pkgs/by-name/py/pyscan/package.nix
index d3b30a701d5b..ff21402636a1 100644
--- a/pkgs/by-name/py/pyscan/package.nix
+++ b/pkgs/by-name/py/pyscan/package.nix
@@ -40,11 +40,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  # Project has no test
-  doCheck = false;
-
-  doInstallCheck = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
