From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/misc/eza/default.nix
Date: Mon, 11 Sep 2023 18:51:19 +0000
Message-ID: <254600.patch.82528feb691f@nixpkgs.nixlore.dev>
In-Reply-To: <254600@nixpkgs.nixlore.dev>
References: <254600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254600/commits/82528feb691fecbb3feecd947bb96526435902fb
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: oxalica <oxalicc@pm.me>
---
 pkgs/tools/misc/eza/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
index adc17f2dad90..45cc0b603b80 100644
--- a/pkgs/tools/misc/eza/default.nix
+++ b/pkgs/tools/misc/eza/default.nix
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
       --fish completions/fish/eza.fish \
       --zsh completions/zsh/_eza
   '' + lib.optionalString exaAlias ''
-    ln -s $out/bin/eza $out/bin/exa
+    ln -s eza $out/bin/exa
   '';
 
   meta = with lib; {
