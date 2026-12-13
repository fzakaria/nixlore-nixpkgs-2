From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/83] awscli2: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:46 +0000
Message-ID: <601939.patch.d9df9c359ae5@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d9df9c359ae55496109e347bd75d09d6de8f0de5
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia52bb40e4e3f026552f27f604bb7413f6a6a6964
---
 pkgs/by-name/aw/awscli2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 1bd7cdfd935c..8dbf03d04438 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -195,7 +195,6 @@ py.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Unified tool to manage your AWS services (AWS CLI v2)";
