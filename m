From: "Vincent Cui" <wenvincent.cui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix opening files with pcmanfm
Date: Tue, 24 Nov 2020 11:42:42 +0000
Message-ID: <104763.patch.35348addf8e2@nixpkgs.nixlore.dev>
In-Reply-To: <104763@nixpkgs.nixlore.dev>
References: <104763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104763/commits/35348addf8e2085358cd1969a20aec8cc93ffd95
X-GitHub-Login: hoppla20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index d0933905bcd1..eea34cacfc04 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -24,7 +24,7 @@ in
       desktopName = longName;
       comment = "Code Editing. Redefined.";
       genericName = "Text Editor";
-      exec = "${executableName} %U";
+      exec = "${executableName} %F";
       icon = "code";
       startupNotify = "true";
       categories = "Utility;TextEditor;Development;IDE;";
