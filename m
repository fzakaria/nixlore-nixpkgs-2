From: "jonathanfishbein1" <jonathanfishbein@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector-of-bool.gitflow: init at 1.2.1
Date: Thu, 20 Jan 2022 16:49:08 +0000
Message-ID: <155906.patch.57c1f0bd2f75@nixpkgs.nixlore.dev>
In-Reply-To: <155906@nixpkgs.nixlore.dev>
References: <155906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155906/commits/57c1f0bd2f7551a2aab743533352ad91a2a16db7
X-GitHub-Login: jonathanfishbein1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 965d05f79002..63f44d3e53e8 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1859,6 +1859,15 @@ let
         };
       };
 
+      vector-of-bool.gitflow = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "gitflow";
+          publisher = "vector-of-bool";
+          version = "1.2.1";
+          sha256 = "sha256-QqjVVDvw/77WIjTmxiXEHprTLsH2NMaS4zvob1DXbvA=";
+        };
+      };
+
       viktorqvarfordt.vscode-pitch-black-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-pitch-black-theme";
