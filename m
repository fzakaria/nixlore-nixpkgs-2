From: "Lena Fuhrimann" <6780471+cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-history-substring-search: 1.0.2 -> 1.1.0
Date: Fri, 28 Jul 2023 11:49:03 +0000
Message-ID: <245861.patch.de1e10bc7834@nixpkgs.nixlore.dev>
In-Reply-To: <245861@nixpkgs.nixlore.dev>
References: <245861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245861/commits/de1e10bc783412637600c9bf148384c781b500f6
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-history-substring-search/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-history-substring-search/default.nix b/pkgs/shells/zsh/zsh-history-substring-search/default.nix
index 63e5fe8281e3..4b2aea76a7b7 100644
--- a/pkgs/shells/zsh/zsh-history-substring-search/default.nix
+++ b/pkgs/shells/zsh/zsh-history-substring-search/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsh-history-substring-search";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "zsh-users";
     repo = "zsh-history-substring-search";
     rev = "v${version}";
-    sha256 = "0y8va5kc2ram38hbk2cibkk64ffrabfv1sh4xm7pjspsba9n5p1y";
+    sha256 = "0vjw4s0h4sams1a1jg9jx92d6hd2swq4z908nbmmm2qnz212y88r";
   };
 
   strictDeps = true;
