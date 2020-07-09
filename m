From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:52 +0000
Message-ID: <92811.patch.d341b7eef010@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/d341b7eef0101b4c55da0df129bf264636e4057b
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 0b86f024d5ba..981f205ead85 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -150,8 +150,6 @@ in
           packages.myPlugins = with pkgs.vimPlugins; {
           start = [
             vim-go # already packaged plugin
-            vim-nix
-            coverage # custom package
             easygrep # custom package
           ];
           opt = [];
