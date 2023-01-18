From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] maintainers: add jboy
Date: Wed, 18 Jan 2023 14:35:24 +0000
Message-ID: <211400.patch.633122395e51@nixpkgs.nixlore.dev>
In-Reply-To: <211400@nixpkgs.nixlore.dev>
References: <211400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211400/commits/633122395e511f42a21dc6f26e0d622e50999f29
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 7 +++++++
 pkgs/development/compilers/minimacy/default.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 030de4b76eee..2953b59b08b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6489,6 +6489,13 @@
     githubId = 221929;
     name = "Jean-Baptiste Giraudeau";
   };
+  jboy = {
+    email = "jboy+nixos@bius.moe";
+    githubId = 2187261;
+    github = "jboynyc";
+    matrix = "@jboy:utwente.io";
+    name = "John Boy";
+  };
   jc = {
     name = "Josh Cooper";
     email = "josh@cooper.is";
diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
index d70519b67746..7d4766570c10 100644
--- a/pkgs/development/compilers/minimacy/default.nix
+++ b/pkgs/development/compilers/minimacy/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       Minimacy is an open-source minimalist computation system based on the principle "Less is more".
       It is designed and programmed by Sylvain Huet.
     '';
-    maintainer  = with lib.maintainers; [ jboy ];
+    maintainers = with lib.maintainers; [ jboy ];
     homepage    = "https://minimacy.net";
     license     = lib.licenses.gpl2;
     platforms   = lib.platforms.linux ++ lib.platforms.darwin;
