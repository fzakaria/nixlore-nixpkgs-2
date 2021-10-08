From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2021-10-06 -> 2021-10-07
Date: Fri, 08 Oct 2021 03:43:26 +0000
Message-ID: <140923.patch.e28ad86a6f04@nixpkgs.nixlore.dev>
In-Reply-To: <140923@nixpkgs.nixlore.dev>
References: <140923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140923/commits/e28ad86a6f04914cb0713cfee30177a6f2f87856
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index 41ff2b435426..de3177f7ca49 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -5,15 +5,15 @@
 , git, nix, nixfmt, jq, coreutils, gnused, curl, cacert }:
 
 stdenv.mkDerivation rec {
-  version = "2021-10-06";
+  version = "2021-10-07";
   pname = "oh-my-zsh";
-  rev = "29b5c182bec4cec7704fb8bac9ee0ab971dfb89a";
+  rev = "dc83d0b7204cf66315471e980729490813b7d915";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    sha256 = "pPBeZj/QTQCIuBtE7+4CmuXacblU4RGXty+cdeQw+54=";
+    sha256 = "7V6v9II48C4OoTf2CBQt+mqfh4kbMb8MspGBkX42Q/c=";
   };
 
   installPhase = ''
