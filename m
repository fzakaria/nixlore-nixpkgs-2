From: "Kyle Ondy" <kyle@ondy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tmuxPlugins.tmux-fzf: unstable-2020-11-23 -> unstable-2020-12-07
Date: Tue, 15 Dec 2020 03:17:37 +0000
Message-ID: <106941.patch.fb06a2b99ad1@nixpkgs.nixlore.dev>
In-Reply-To: <106941@nixpkgs.nixlore.dev>
References: <106941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106941/commits/fb06a2b99ad1db9e5305374c79cc5a8a7120d880
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 92af02596c9c..046ee132bbbb 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -447,12 +447,12 @@ in rec {
 
   tmux-fzf = mkDerivation {
     pluginName = "tmux-fzf";
-    version = "unstable-2020-11-23";
     rtpFilePath = "main.tmux";
+    version = "unstable-2020-12-07";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "tmux-fzf";
-      rev = "312685b2a7747b61f1f4a96bd807819f1450479d";
+      rev = "5efeb91086040a3becf5372fb38258acd0579954";
       sha256 = "1z0zmsf8asxs9wbwvkiyd81h93wb2ikl8nxxc26sdpi6l333q5s9";
     };
     postInstall = ''
