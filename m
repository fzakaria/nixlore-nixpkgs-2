From: "Robert Greener" <me@r0bert.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel10k: add powerlevel9k.zsh-theme to install phase
Date: Wed, 07 Sep 2022 12:08:32 +0000
Message-ID: <190123.patch.ea3d9cc8cec2@nixpkgs.nixlore.dev>
In-Reply-To: <190123@nixpkgs.nixlore.dev>
References: <190123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190123/commits/ea3d9cc8cec22620444abc8baf39b64ee0f207cd
X-GitHub-Login: 0xr0bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Robert Greener <me@r0bert.dev>
---
 pkgs/shells/zsh/zsh-powerlevel10k/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
index cdda7d81f41d..4f5e21ec8cf7 100644
--- a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
+++ b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -D powerlevel10k.zsh-theme --target-directory=$out/share/zsh-powerlevel10k
+    install -D powerlevel9k.zsh-theme --target-directory=$out/share/zsh-powerlevel10k
     install -D config/* --target-directory=$out/share/zsh-powerlevel10k/config
     install -D internal/* --target-directory=$out/share/zsh-powerlevel10k/internal
     cp -R gitstatus $out/share/zsh-powerlevel10k/gitstatus
