From: "Ana Hobden" <operator@hoverbear.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add meta.mainProgram
Date: Tue, 27 Apr 2021 14:08:12 +0000
Message-ID: <120872.patch.87d77c6d886c@nixpkgs.nixlore.dev>
In-Reply-To: <120872@nixpkgs.nixlore.dev>
References: <120872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120872/commits/87d77c6d886ccee6993f502c2f02c1e7462d1499
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ana Hobden <operator@hoverbear.org>
---
 pkgs/applications/editors/vscode/vscode.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 35637c8fc867..f517f95a812d 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -45,6 +45,7 @@ in
         Open source source code editor developed by Microsoft for Windows,
         Linux and macOS
       '';
+      mainProgram = "code";
       longDescription = ''
         Open source source code editor developed by Microsoft for Windows,
         Linux and macOS. It includes support for debugging, embedded Git
