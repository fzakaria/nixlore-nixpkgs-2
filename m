From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix bad onedark source file
Date: Mon, 28 Dec 2020 17:01:18 +0000
Message-ID: <107817.patch.fb1b3a382872@nixpkgs.nixlore.dev>
In-Reply-To: <107817@nixpkgs.nixlore.dev>
References: <107817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107817/commits/fb1b3a3828721efe7fef783b938e85eac1dfb39e
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index f10a2846de05..c843bbf7fba5 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -290,6 +290,7 @@ in rec {
 
   onedark-theme = mkDerivation {
     pluginName = "onedark-theme";
+    rtpFilePath = "tmux-onedark-theme.tmux";
     version = "unstable-2020-06-07";
     src = fetchFromGitHub {
       owner = "odedlaz";
