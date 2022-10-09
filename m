From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt515: update qtscript version
Date: Sun, 09 Oct 2022 01:49:09 +0000
Message-ID: <195166.patch.6cb7c514fc7c@nixpkgs.nixlore.dev>
In-Reply-To: <195166@nixpkgs.nixlore.dev>
References: <195166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195166/commits/6cb7c514fc7c73a66b5f0e10c63853e13a5e1738
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index e05963a4aaf1..8c40a49ac0a7 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -2,9 +2,7 @@
 
 let
   version = "5.15.6";
-  overrides = {
-    qtscript.version = "5.15.4";
-  };
+  overrides = {};
 
   mk = name: args:
     let
