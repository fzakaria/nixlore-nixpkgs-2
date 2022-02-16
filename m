From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vim: Update .github/CODEOWNERS and .github/labeler.yml
Date: Wed, 16 Feb 2022 15:00:17 +0000
Message-ID: <160336.patch.b71ebb32cede@nixpkgs.nixlore.dev>
In-Reply-To: <160336@nixpkgs.nixlore.dev>
References: <160336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160336/commits/b71ebb32cedef576181e519380f42d1e2fc5d312
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS  | 2 +-
 .github/labeler.yml | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 26b4e54659f6..44007ca4828f 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -226,7 +226,7 @@
 /pkgs/applications/editors/neovim      @jonringer @teto
 
 # VimPlugins
-/pkgs/misc/vim-plugins         @jonringer @softinio
+/pkgs/applications/editors/vim/plugins         @jonringer
 
 # VsCode Extensions
 /pkgs/applications/editors/vscode/extensions   @jonringer
diff --git a/.github/labeler.yml b/.github/labeler.yml
index a3c1ed1b587f..c5c10d3e4bc1 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -142,7 +142,7 @@
 "6.topic: vim":
   - doc/languages-frameworks/vim.section.md
   - pkgs/applications/editors/vim/**/*
-  - pkgs/misc/vim-plugins/**/*
+  - pkgs/applications/editors/vim/plugins/**/*
   - nixos/modules/programs/neovim.nix
   - pkgs/applications/editors/neovim/**/*
 
