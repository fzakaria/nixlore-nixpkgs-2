From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.better-mouse-mode: init at unstable-2017-10-16
Date: Thu, 04 Jun 2020 12:01:19 +0000
Message-ID: <89477.patch.7925e21002dd@nixpkgs.nixlore.dev>
In-Reply-To: <89477@nixpkgs.nixlore.dev>
References: <89477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89477/commits/7925e21002dd408ee13f529cd3ab391bdb4b1cf7
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 23c513ea175c..a37d66727c24 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -64,6 +64,17 @@ in rec {
     };
   };
 
+  better-mouse-mode = mkDerivation {
+    pluginName = "scroll_copy_mode";
+    version = "unstable-2017-10-16";
+    src = fetchFromGitHub {
+      owner = "NHDaly";
+      repo = "tmux-better-mouse-mode";
+      rev = "aa59077c635ab21b251bd8cb4dc24c415e64a58e";
+      hash = "sha256:nPNa3JvDgptGvy2vpo0WSZytyu7kFSEn/Jp/OGA0ZBg=";
+    };
+  };
+
   continuum = mkDerivation {
     pluginName = "continuum";
     version = "unstable-2018-02-23";
