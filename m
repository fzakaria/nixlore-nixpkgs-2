From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/83] lichess-bot: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:52 +0000
Message-ID: <601939.patch.9fb76b770ba3@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/9fb76b770ba3d01758f617f2eddb18bbc902901a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I90f731ea8f80481cd15343da50c8c68a6a6a6964
---
 pkgs/by-name/li/lichess-bot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 6534a99cfc44..e9a967d186de 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -47,7 +47,6 @@ python3Packages.buildPythonApplication {
     versionCheckHook
   ];
   versionCheckProgramArg = "--disable_auto_logging";
-  doInstallCheck = true;
 
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
