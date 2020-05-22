From: "El-Hussein Abdelraouf" <hussein@raoufs.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add %U to exec command of the desktop item of vscode
Date: Fri, 22 May 2020 18:59:59 +0000
Message-ID: <88623.patch.e4cb9739ab20@nixpkgs.nixlore.dev>
In-Reply-To: <88623@nixpkgs.nixlore.dev>
References: <88623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88623/commits/e4cb9739ab20e4d691a07ef7032f617edc8e5a7c
X-GitHub-Login: husseinraoouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 30060086fb53..38d695bd74ac 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -24,7 +24,7 @@ in
       desktopName = longName;
       comment = "Code Editing. Redefined.";
       genericName = "Text Editor";
-      exec = executableName;
+      exec = "${executableName} %U";
       icon = "code";
       startupNotify = "true";
       categories = "Utility;TextEditor;Development;IDE;";
