From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/83] joystickwake: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:50 +0000
Message-ID: <601939.patch.69e7b18a61c0@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/69e7b18a61c09246053cd27017bdc5ae2939af19
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I074d295d1c206a9dc421c03da1d87c3f6a6a6964
---
 pkgs/by-name/jo/joystickwake/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index 97d4b92d8c6c..ec016a819da3 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -45,8 +45,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installManPage joystickwake.1
   '';
 
-  doInstallCheck = true;
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
