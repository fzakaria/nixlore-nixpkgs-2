From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/83] python3Packages.rtf-tokenize: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:32 +0000
Message-ID: <601939.patch.cbba785396f6@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/cbba785396f6ad27cda686e411f314b331c6b548
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I477469a2dfb91bdafaaafcf33e3f06b86a6a6964
---
 pkgs/development/python-modules/rtf-tokenize/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtf-tokenize/default.nix b/pkgs/development/python-modules/rtf-tokenize/default.nix
index 1b19d1856b43..4c53d92641da 100644
--- a/pkgs/development/python-modules/rtf-tokenize/default.nix
+++ b/pkgs/development/python-modules/rtf-tokenize/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  doInstallCheck = true;
-
   nativeInstallCheckInputs = [
     versionCheckHook
     which
