From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/83] jiratui: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:49 +0000
Message-ID: <601939.patch.d680d9210a57@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d680d9210a57af01df368a94ee2d01bf9d139e65
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I40f144568b692ee15500640b17f1fe7f6a6a6964
---
 pkgs/by-name/ji/jiratui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index f2efa8437fe4..524953aa8cba 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -60,7 +60,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "jiratui"
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
