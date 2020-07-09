From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:50 +0000
Message-ID: <92811.patch.80134849539c@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/80134849539c9c56dba826414eb53b3660909c51
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index a1b3afa05c13..d1404523e473 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -153,8 +153,6 @@ let
 in
 
 {
-  environment.variables = { EDITOR = "vim"; };
-
   environment.systemPackages = [
     (
       pkgs.neovim.override {
