From: "Sibyl" <129029530+yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.coop-nvim: init at 1.2.0-0
Date: Mon, 07 Dec 2026 03:34:07 +0000
Message-ID: <598578.patch.ec7c1ae6c02f@nixpkgs.nixlore.dev>
In-Reply-To: <598578@nixpkgs.nixlore.dev>
References: <598578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598578/commits/ec7c1ae6c02f166261410c0c505b477c4e5c05d6
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 14364e3b27f5..4ec5208f9ef4 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -10,6 +10,7 @@ let
   luarocksPackageNames = [
     # # keep-sorted start case=no
     "canola-nvim"
+    "coop-nvim"
     "fidget-nvim"
     "fzf-lua"
     "gitsigns-nvim"
