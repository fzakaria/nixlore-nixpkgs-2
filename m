From: "Tim Steinbach" <tim.steinbach@shopify.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_oh-my-zsh:_2022-10-07_=E2=86=92_2022-10-12?=
Date: Wed, 12 Oct 2022 13:48:11 +0000
Message-ID: <195666.patch.cd0413ca92cc@nixpkgs.nixlore.dev>
In-Reply-To: <195666@nixpkgs.nixlore.dev>
References: <195666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195666/commits/cd0413ca92ccd764e76c60d4fbc07cb2d4265c74
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index ff524568b00c..18609c78e333 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -5,15 +5,15 @@
 , git, nix, nixfmt, jq, coreutils, gnused, curl, cacert, bash }:
 
 stdenv.mkDerivation rec {
-  version = "2022-10-07";
+  version = "2022-10-12";
   pname = "oh-my-zsh";
-  rev = "11daa7dd5f22acadef1135000e92cc899e22c134";
+  rev = "b9be3a43b4da579299b4426b1ba9121f746e2555";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    sha256 = "xtDymRvgm3VHTY3Hh6ikGTY8DQ5jn7Oc44b3HMXz75U=";
+    sha256 = "KKvIYEYh8wpgil8d+Uf9M7uk0etPMOtrTjESa2hwJu4=";
   };
 
   strictDeps = true;
