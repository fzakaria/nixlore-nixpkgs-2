From: "Daniel Ebbert" <debbert@uni-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.davidlday.languagetool-linter: 0.18.0 -> 0.19.0
Date: Thu, 20 Jan 2022 17:06:41 +0000
Message-ID: <155911.patch.7fd67a657b45@nixpkgs.nixlore.dev>
In-Reply-To: <155911@nixpkgs.nixlore.dev>
References: <155911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155911/commits/7fd67a657b457eb3dbcb830bfec7b2857fc51607
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 965d05f79002..b764af0ad74a 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -496,8 +496,8 @@ let
         mktplcRef = {
           name = "languagetool-linter";
           publisher = "davidlday";
-          version = "0.18.0";
-          sha256 = "sha256-AYINgq1BMfh7p4xhwSC2Www6dQvyQAGTA45HJsmMGDg=";
+          version = "0.19.0";
+          sha256 = "sha256-crq6CTXpzwHJL8FPIBneAGjDgUUNdpBt6rIaMCr1F1U=";
         };
         meta = with lib; {
           description = "LanguageTool integration for VS Code";
