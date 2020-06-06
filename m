From: "Sherub Thakur" <sherub.thakur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tmux-onedark-theme: init
Date: Sat, 06 Jun 2020 10:41:50 +0000
Message-ID: <89623.patch.9b5a73b1b0d2@nixpkgs.nixlore.dev>
In-Reply-To: <89623@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623/commits/9b5a73b1b0d2c9fd18395b67bf0294c69264bedf
X-GitHub-Login: nixypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding another theme for tmux.
https://github.com/odedlaz/tmux-onedark-theme
---
 pkgs/misc/tmux-plugins/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 23c513ea175c..c460ce5c32ca 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -202,6 +202,18 @@ in rec {
       sha256 = "10s0xdhmg0dhpj13ybcq72pw3xgb2dq5v5h2mwidzqyh9g17wndh";
     };
   };
+  
+  onedark-theme = mkDerivation {
+    pluginName = "onedark-theme";
+    version = "unstable-2020-06-07";
+    src = pkgs.fetchFromGitHub {
+      owner = "odedlaz";
+      repo = "tmux-onedark-theme";
+      rev = "3607ef889a47dd3b4b31f66cda7f36da6f81b85c";
+      sha256 = "19jljshwp2p83b634cd1mw69091x42jj0dg40ipw61qy6642h2m5";
+    };
+  };
+
 
   pain-control = mkDerivation {
     pluginName = "pain-control";
