From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vsce/ethansk.restore-terminals: init at 1.1.6
Date: Mon, 03 Jan 2022 09:21:13 +0000
Message-ID: <153306.patch.e468d3191e75@nixpkgs.nixlore.dev>
In-Reply-To: <153306@nixpkgs.nixlore.dev>
References: <153306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153306/commits/e468d3191e75ccf9f3e1784a00ca59aca9a0065c
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 47b1608a3eca..ca96e7452d83 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -622,6 +622,15 @@ let
         };
       };
 
+      ethansk.restore-terminals = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "restore-terminals";
+          publisher = "ethansk";
+          version = "1.1.6";
+          sha256 = "sha256-XCgxphXIJ/y85IR/qEQhGsbnqWFRWvbyIDchnVTUqMg=";
+        };
+      };
+
       eugleo.magic-racket = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "magic-racket";
