From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/83] safeeyes: enable version check
Date: Sun, 13 Dec 2026 17:30:05 +0000
Message-ID: <601939.patch.77e1f26c24fa@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/77e1f26c24fa81c1d49011c2a3dd6f01cf4d57b8
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6dfd31c0a50ddc6b3b732c7bba31b0a26a6a6964
---
 pkgs/by-name/sa/safeeyes/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index 28b5ef300fe6..7d544232ec84 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -71,11 +71,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     )
   '';
 
-  doCheck = false; # no tests
-
   pythonImportsCheck = [ "safeeyes" ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
