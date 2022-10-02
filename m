From: "Mango The Fourth" <40720523+MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use a better name in the version argument
Date: Sun, 02 Oct 2022 13:27:02 +0000
Message-ID: <194065.patch.baa99f9f47ef@nixpkgs.nixlore.dev>
In-Reply-To: <194065@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065/commits/baa99f9f47ef749989010fe37c9e10c579f773ac
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index 2c3d0eb4429c..392869f13214 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -10,7 +10,7 @@
 rec {
   buildVimPlugin = attrs@{
     pname,
-    version ? "«version-missing»",
+    version ? "unknown",
     namePrefix ? "vimplugin-",
     src,
     unpackPhase ? "",
