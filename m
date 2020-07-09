From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:49 +0000
Message-ID: <92811.patch.d3087b2c415c@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/d3087b2c415c32e5e85ff929512fe4e6ed0186e5
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index a4f7327ca8fd..a1b3afa05c13 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -156,12 +156,6 @@ in
   environment.variables = { EDITOR = "vim"; };
 
   environment.systemPackages = [
-    pkgs.fzf
-    pkgs.git
-    pkgs.gitAndTools.gh
-    pkgs.nodejs
-    pkgs.nodePackages.serverless
-    pkgs.ripgrep
     (
       pkgs.neovim.override {
         vimAlias = true;
