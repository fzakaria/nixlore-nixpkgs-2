From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:54 +0000
Message-ID: <92811.patch.f9e3cad4187c@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/f9e3cad4187c076419002679e2e91c281ea543ba
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 2eed9ab3c233..626f778c621b 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -145,7 +145,6 @@ in
   environment.systemPackages = [
     (
       pkgs.neovim.override {
-        vimAlias = true;
         configure = {
           packages.myPlugins = with pkgs.vimPlugins; {
           start = [
