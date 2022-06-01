From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] universal-ctags: set meta.mainProgram
Date: Wed, 01 Jun 2022 07:58:59 +0000
Message-ID: <175707.patch.d30a0607ffa2@nixpkgs.nixlore.dev>
In-Reply-To: <175707@nixpkgs.nixlore.dev>
References: <175707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175707/commits/d30a0607ffa2c65e1e2c236a2f0e02df547bad47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58fabf558bf98a6436674ba75aaaa2b98684c78d)
---
 pkgs/development/tools/misc/universal-ctags/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 7b097d221262..c3bf856bc9bc 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     # universal-ctags is preferred over emacs's ctags
     priority = 1;
+    mainProgram = "ctags";
     maintainers = [ maintainers.mimame ];
   };
 }
