From: "CompEng0001" <40290417+CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/editors/vscode/extensions/default.nix
Date: Mon, 08 Aug 2022 17:01:38 +0000
Message-ID: <185684.patch.5766e02f4442@nixpkgs.nixlore.dev>
In-Reply-To: <185684@nixpkgs.nixlore.dev>
References: <185684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185684/commits/5766e02f444226d296e8c9f4f23f6a9e3e705922
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1047704defa1..c3d2ebc1d4d7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1885,7 +1885,7 @@ let
         };
         meta = with lib; {
           changelog = "https://github.com/RandomFractals/vscode-data-preview/blob/master/CHANGELOG.md";
-          description = "Data preview for mulitple file extensions";
+          description = "A VS Code extension for data preview supporting multiple file extensions";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=RandomFractalsInc.vscode-data-preview";
           homepage = "https://github.com/RandomFractals/vscode-data-preview";
           license = licenses.asl20;
