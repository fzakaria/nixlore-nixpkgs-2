From: "Hongchang Wu" <wuhc85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.nord: init at 0.3.0
Date: Sat, 19 Sep 2020 00:44:40 +0000
Message-ID: <98246.patch.9583f5295eb7@nixpkgs.nixlore.dev>
In-Reply-To: <98246@nixpkgs.nixlore.dev>
References: <98246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98246/commits/9583f5295eb76fc3bc0ce08686842c3764644b00
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index f1f1bc5c8c59..8efa0000da7b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -184,6 +184,17 @@ in rec {
     };
   };
 
+  nord = mkDerivation rec {
+    pluginName = "nord";
+    version = "0.3.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "arcticicestudio";
+      repo = "nord-tmux";
+      rev = "v${version}";
+      sha256 = "14xhh49izvjw4ycwq5gx4if7a0bcnvgsf3irywc3qps6jjcf5ymk";
+    };
+  };
+
   maildir-counter = mkDerivation {
     pluginName = "maildir-counter";
     version = "unstable-2016-11-25";
