From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-completions: fix code style
Date: Sat, 13 Aug 2022 21:09:23 +0000
Message-ID: <186504.patch.c3edf8a264e4@nixpkgs.nixlore.dev>
In-Reply-To: <186504@nixpkgs.nixlore.dev>
References: <186504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186504/commits/c3edf8a264e47d33529eea499425bbf17ab00aca
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/shells/zsh/zsh-completions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-completions/default.nix b/pkgs/shells/zsh/zsh-completions/default.nix
index f75570a46b5b..d5a66e366bd3 100644
--- a/pkgs/shells/zsh/zsh-completions/default.nix
+++ b/pkgs/shells/zsh/zsh-completions/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub}:
+{ lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "zsh-completions";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  installPhase= ''
+  installPhase = ''
     install -D --target-directory=$out/share/zsh/site-functions src/*
   '';
 
