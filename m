From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix/vimPlugin: Derpface fix.
Date: Tue, 09 Nov 2021 00:04:54 +0000
Message-ID: <145146.patch.da5979728323@nixpkgs.nixlore.dev>
In-Reply-To: <145146@nixpkgs.nixlore.dev>
References: <145146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145146/commits/da5979728323893014bbf4367894b89691cb0bdd
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 696b5538044b..3f896946758a 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -773,7 +773,7 @@ self: super: {
   });
 
   vim-fzf-coauthorship = super.vim-fzf-coauthorship.overrideAttrs (old: {
-    dependencies = with self; [ vim-fzf ];
+    dependencies = with self; [ fzf-vim ];
   });
 
   # change the go_bin_path to point to a path in the nix store. See the code in
