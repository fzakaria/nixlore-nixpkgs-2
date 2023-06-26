From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2023-06-19 -> 2023-06-20
Date: Mon, 26 Jun 2023 02:09:53 +0000
Message-ID: <239853.patch.e10e22f890bb@nixpkgs.nixlore.dev>
In-Reply-To: <239853@nixpkgs.nixlore.dev>
References: <239853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239853/commits/e10e22f890bb194b306f6e955ccfdda31eff9aa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index 56a475d2513e..0d2db8f28795 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -5,15 +5,15 @@
 , git, nix, nixfmt, jq, coreutils, gnused, curl, cacert, bash }:
 
 stdenv.mkDerivation rec {
-  version = "2023-06-19";
+  version = "2023-06-20";
   pname = "oh-my-zsh";
-  rev = "c0e811c90df387eca4223c7d4dbb3f2d32a684c7";
+  rev = "8a6fc5c16d49368dc8f9ddd965a9e25ef652e129";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    sha256 = "sha256-Kv6sA4ICKcLi4jU16fBwnCHbHbOyYUvjVA4Gl0WQAeI=";
+    sha256 = "sha256-/t4BUntSWNES8c+ePFOPniqYp2edlgc4IWW4RKfDZsU=";
   };
 
   strictDeps = true;
