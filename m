From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2022-05-15 -> 2022-05-25
Date: Thu, 26 May 2022 08:10:50 +0000
Message-ID: <174695.patch.3d64bf8c568d@nixpkgs.nixlore.dev>
In-Reply-To: <174695@nixpkgs.nixlore.dev>
References: <174695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174695/commits/3d64bf8c568d36dcf90f2a18ec0583b4b260da5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index d9ff7d932d58..502e92a1baea 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -5,15 +5,15 @@
 , git, nix, nixfmt, jq, coreutils, gnused, curl, cacert, bash }:
 
 stdenv.mkDerivation rec {
-  version = "2022-05-15";
+  version = "2022-05-25";
   pname = "oh-my-zsh";
-  rev = "39b600e9e564db3dec265fcf2e3db4b5568dd93a";
+  rev = "e9e8c6b54d594109041bdd4bc3902b40f9ae8849";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    sha256 = "wbqArHOfqKxR57LOxxVzqMbWm2U12y7CF68La0BMUA4=";
+    sha256 = "afSA6OJm1ydw0/yBZx9QLyt4z7nWjQBAb+77Gw6nR4g=";
   };
 
   strictDeps = true;
