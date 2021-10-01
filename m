From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.davidlday.languagetool-linter: styling fixup
Date: Fri, 01 Oct 2021 19:39:37 +0000
Message-ID: <140190.patch.cfcabdb26887@nixpkgs.nixlore.dev>
In-Reply-To: <140190@nixpkgs.nixlore.dev>
References: <140190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140190/commits/cfcabdb26887103c091a36cb4593f4bd8d8d0b39
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index c2cff5abf959..9b2b7fa2476f 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -414,9 +414,8 @@ let
           sha256 = "sha256-AYINgq1BMfh7p4xhwSC2Www6dQvyQAGTA45HJsmMGDg=";
         };
         meta = with lib; {
-          description = "LanguageTool integration for VS Code.";
-          downloadPage =
-            "https://marketplace.visualstudio.com/items?itemName=davidlday.languagetool-linter";
+          description = "LanguageTool integration for VS Code";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=davidlday.languagetool-linter";
           homepage = "https://github.com/davidlday/vscode-languagetool-linter";
           license = licenses.asl20;
           maintainers = with maintainers; [ ebbertd ];
