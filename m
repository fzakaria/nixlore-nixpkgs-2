From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel9k: fix longdescription
Date: Sun, 09 Jul 2023 15:44:16 +0000
Message-ID: <242494.patch.7d0994b59b7d@nixpkgs.nixlore.dev>
In-Reply-To: <242494@nixpkgs.nixlore.dev>
References: <242494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242494/commits/7d0994b59b7d568e566f320131b0dc3aba81c5b5
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-powerlevel9k/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-powerlevel9k/default.nix b/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
index 0c4a47f8ce22..35d5aa48b0c1 100644
--- a/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
+++ b/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     description = "A beautiful theme for zsh";
     longDescription = ''
       To make use of this derivation, use
-      `programs.zsh.promptInit = "source ''${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`
+      `programs.zsh.promptInit = "source ''${pkgs.zsh-powerlevel9k}/share/zsh-powerlevel9k/powerlevel9k.zsh-theme";`
     '';
     homepage = "https://github.com/bhilburn/powerlevel9k";
     license = lib.licenses.mit;
