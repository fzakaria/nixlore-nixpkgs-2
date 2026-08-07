From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] tmuxPlugins.tmux-which-key: fix version date
Date: Fri, 07 Aug 2026 01:26:59 +0000
Message-ID: <550063.patch.e9a3c615762a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/e9a3c615762abb8d7e118e076fadc8163bdf5765
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alexwforsythe/tmux-which-key/commit/1f419775caf136a60aac8e3a269b51ad10b51eb6 was made at 2024-07-08
---
 pkgs/misc/tmux-plugins/tmux-which-key/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
index a86ffb6a0308..7d2c0aab0c69 100644
--- a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
+++ b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
@@ -8,7 +8,7 @@
 mkTmuxPlugin {
   pluginName = "tmux-which-key";
   rtpFilePath = "plugin.sh.tmux";
-  version = "0-unstable-2024-06-08";
+  version = "0-unstable-2024-07-08";
   buildInputs = [
     check-jsonschema
     (python3.withPackages (ps: with ps; [ pyyaml ]))
