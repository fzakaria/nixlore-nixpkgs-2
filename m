From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/shells/zsh/zsh-fzf-tab/default.nix
Date: Sun, 24 Jan 2021 13:14:52 +0000
Message-ID: <110694.patch.40c3d50634ed@nixpkgs.nixlore.dev>
In-Reply-To: <110694@nixpkgs.nixlore.dev>
References: <110694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110694/commits/40c3d50634eddd60d5d01179ad11ebfca8a1783a
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-fzf-tab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
index cdb5924ff05d..b48eda0a728a 100644
--- a/pkgs/shells/zsh/zsh-fzf-tab/default.nix
+++ b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, ncurses }:
 
 let
-     INSTALL_PATH="${placeholder "out"}/share/fzf-tab";
+  INSTALL_PATH="${placeholder "out"}/share/fzf-tab";
 in stdenv.mkDerivation rec {
   pname = "zsh-fzf-tab";
   version = "unstable-2021-01-24";
