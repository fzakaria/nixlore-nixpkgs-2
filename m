From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/83] qr-backup: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:04 +0000
Message-ID: <601939.patch.a7d6f4f59ef8@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/a7d6f4f59ef8e965829b1d1f1fa10b32b9e8506e
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: If71e0a1ed5a700e11c3c66cd5f0123366a6a6964
---
 pkgs/by-name/qr/qr-backup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
index 54aa01cd315a..abb8118e8787 100644
--- a/pkgs/by-name/qr/qr-backup/package.nix
+++ b/pkgs/by-name/qr/qr-backup/package.nix
@@ -75,7 +75,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   doCheck = true;
-  doInstallCheck = true;
   nativeCheckInputs = [
     versionCheckHook
     which
