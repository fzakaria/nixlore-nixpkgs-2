From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimUtils.packDir: expose packDir function
Date: Mon, 27 Sep 2021 08:20:55 +0000
Message-ID: <139608.patch.320235ce214d@nixpkgs.nixlore.dev>
In-Reply-To: <139608@nixpkgs.nixlore.dev>
References: <139608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139608/commits/320235ce214d1078eb98cccabc1c2287a66b4680
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it can be useful for some
---
 pkgs/misc/vim-plugins/vim-utils.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 10295ab6b2b0..60b9b60806d5 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -399,6 +399,7 @@ in
 rec {
   inherit vimrcFile;
   inherit vimrcContent;
+  inherit packDir;
 
   # shell script with custom name passing [-u vimrc] [-U gvimrc] to vim
   vimWithRC = {
