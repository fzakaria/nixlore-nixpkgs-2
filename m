From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/83] iredis: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:48 +0000
Message-ID: <601939.patch.1f65cd524870@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/1f65cd5248700ac2065b8b2f62abf1bc2b2ed35c
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ifc574e8361017afae93f5c8be53475806a6a6964
---
 pkgs/by-name/ir/iredis/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
index 698ae6d625c8..8056daa855d9 100644
--- a/pkgs/by-name/ir/iredis/package.nix
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -66,7 +66,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  doInstallCheck = true;
 
   meta = {
     description = "Terminal Client for Redis with AutoCompletion and Syntax Highlighting";
