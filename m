From: "Potato Hatsue" <1793913507@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvfetcher: update runtime dependency
Date: Fri, 09 Jun 2023 15:31:49 +0000
Message-ID: <236866.patch.7373c0a38bc2@nixpkgs.nixlore.dev>
In-Reply-To: <236866@nixpkgs.nixlore.dev>
References: <236866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236866/commits/7373c0a38bc287393562596e546a7773a3cfd8c4
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9624b28e1159..eff7e8f95956 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1016,7 +1016,7 @@ self: super: builtins.intersectAttrs super {
         wrapProgram "$out/bin/nvfetcher" --prefix 'PATH' ':' "${
           pkgs.lib.makeBinPath [
             pkgs.nvchecker
-            pkgs.nix-prefetch
+            pkgs.nix-prefetch-git
             pkgs.nix-prefetch-docker
           ]
         }"
