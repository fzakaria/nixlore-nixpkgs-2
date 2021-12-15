From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2021-12-13 -> 2021-12-13
Date: Wed, 15 Dec 2021 09:13:26 +0000
Message-ID: <150809.patch.a2ac149774f7@nixpkgs.nixlore.dev>
In-Reply-To: <150809@nixpkgs.nixlore.dev>
References: <150809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150809/commits/a2ac149774f7e8edfd1cb5c934b16df1f567f7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index deec8d9b838b..66f9a724986c 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation rec {
   version = "2021-12-13";
   pname = "oh-my-zsh";
-  rev = "9a3d853481645ae0f961e9cc8421fc5d84e2c3c3";
+  rev = "5403db85998ff0c087bc97d972e1e76551127b7e";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    sha256 = "TFktV7xBm3KaRfW+cUGdwIZZD7TfU0gaq4J8cKBjtMM=";
+    sha256 = "xv/qruRy96omAaboedcG6+KTkR3CkaFDgw/agihTCNs=";
   };
 
   installPhase = ''
