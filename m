From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove zauberpony
Date: Wed, 22 Jun 2022 16:18:56 +0000
Message-ID: <178592.patch.cc4507b77d4a@nixpkgs.nixlore.dev>
In-Reply-To: <178592@nixpkgs.nixlore.dev>
References: <178592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178592/commits/cc4507b77d4ae01042f6194c1c98e40e1a6a5f68
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

users seems deleted
---
 maintainers/maintainer-list.nix           | 6 ------
 pkgs/development/tools/hcloud/default.nix | 2 +-
 pkgs/development/tools/vultr/default.nix  | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 80b7a3d261e8..dcb14ce21a81 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14131,12 +14131,6 @@
     githubId = 3449926;
     name = "David Costa";
   };
-  zauberpony = {
-    email = "elmar@athmer.org";
-    github = "zauberpony";
-    githubId = 250877;
-    name = "Elmar Athmer";
-  };
   zakkor = {
     email = "edward.dalbon@gmail.com";
     github = "zakkor";
diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
index e311a4b8107c..c00e09c58e2e 100644
--- a/pkgs/development/tools/hcloud/default.nix
+++ b/pkgs/development/tools/hcloud/default.nix
@@ -31,6 +31,6 @@ buildGoModule rec {
     description = "A command-line interface for Hetzner Cloud, a provider for cloud virtual private servers";
     homepage = "https://github.com/hetznercloud/cli";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.zauberpony ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
index 2f1d6618d3fe..23deab162ce3 100644
--- a/pkgs/development/tools/vultr/default.nix
+++ b/pkgs/development/tools/vultr/default.nix
@@ -16,6 +16,6 @@ buildGoPackage rec {
     description = "A command line tool for Vultr services, a provider for cloud virtual private servers";
     homepage = "https://github.com/JamesClonk/vultr";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.zauberpony ];
+    maintainers = [ ];
   };
 }
