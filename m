From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:51 +0000
Message-ID: <92811.patch.866e4525d9d6@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/866e4525d9d6edc0b81a331a08179d1353e70ec4
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index d1404523e473..0b86f024d5ba 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -129,17 +129,6 @@ If one of your favourite plugins isn't packaged, you can package it yourself:
 { config, pkgs, ... }:
 
 let
-
-  coverage = pkgs.vimUtils.buildVimPlugin {
-    name = "vim-coverage";
-    src = pkgs.fetchFromGitHub {
-      owner = "ruanyl";
-      repo = "coverage.vim";
-      rev = "1d4cd01e1e99d567b640004a8122be8105046921";
-      sha256 = "1vr6ylppwd61rj0l7m6xb0scrld91wgqm0bvnxs54b20vjbqcsap";
-    };
-  };
-
   easygrep = pkgs.vimUtils.buildVimPlugin {
     name = "vim-easygrep";
     src = pkgs.fetchFromGitHub {
