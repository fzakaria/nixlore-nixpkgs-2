From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/83] tft-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:09 +0000
Message-ID: <601939.patch.f2621b40556c@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/f2621b40556c87c8d8a6687809239e7adaeb5aa4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I43e9623059d2f417f67043c4f255743c6a6a6964
---
 pkgs/by-name/tf/tft-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
index b35713b72a99..fa37963a1952 100644
--- a/pkgs/by-name/tf/tft-cli/package.nix
+++ b/pkgs/by-name/tf/tft-cli/package.nix
@@ -41,7 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
-  doInstallCheck = true;
 
   meta = {
     homepage = "https://testing-farm.io/";
