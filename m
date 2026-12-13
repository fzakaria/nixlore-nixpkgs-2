From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/83] xsser: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:44 +0000
Message-ID: <601939.patch.99a462a71efb@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/99a462a71efb6a92136de11a2f61814830526aa3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5deb03d4c9133934cec38ff3234bc8d36a6a6964
---
 pkgs/by-name/xs/xsser/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsser/package.nix b/pkgs/by-name/xs/xsser/package.nix
index f78e7c05e5e0..a3edc867e725 100644
--- a/pkgs/by-name/xs/xsser/package.nix
+++ b/pkgs/by-name/xs/xsser/package.nix
@@ -62,8 +62,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   preFixup = ''
     makeWrapperArgs+=(--prefix PATH : ${
       lib.makeBinPath [
