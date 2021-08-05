From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: remove default sourceExecutableName generic.nix sets it to executableName by default if not set if set, it prevents the correct sourceExecutableName being set for -insiders
Date: Thu, 05 Aug 2021 14:16:56 +0000
Message-ID: <132788.patch.8ad08a94d933@nixpkgs.nixlore.dev>
In-Reply-To: <132788@nixpkgs.nixlore.dev>
References: <132788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132788/commits/8ad08a94d933bd532aecf2ec531495b04a50b2a6
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 23af04462ba4..908739b6aa30 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -27,7 +27,6 @@ in
     version = "1.58.2";
     pname = "vscode";
 
-    sourceExecutableName = "code";
     executableName = "code" + lib.optionalString isInsiders "-insiders";
     longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
     shortName = "Code" + lib.optionalString isInsiders " - Insiders";
