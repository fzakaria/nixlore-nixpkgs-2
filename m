From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/misc/vim-plugins/overrides.nix
Date: Wed, 26 May 2021 16:03:59 +0000
Message-ID: <124512.patch.cd1eb730adbb@nixpkgs.nixlore.dev>
In-Reply-To: <124512@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512/commits/cd1eb730adbb48b643050bcdf70b90705969c08c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index bdf3da6ed6d1..fb36118141ed 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -294,9 +294,7 @@ self: super: {
     dependencies = with self; [ himalaya ];
     preFixup = ''
       substituteInPlace $out/share/vim-plugins/himalaya-vim/plugin/himalaya.vim \
-        --replace \
-          'if !executable("himalaya")' \
-          'if v:false'
+        --replace 'if !executable("himalaya")' 'if v:false'
     '';
     postFixup = ''
       mkdir -p $out/bin
