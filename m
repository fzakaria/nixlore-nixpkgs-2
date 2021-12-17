From: "Anuj More" <anujmorex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.pry-nav: init at 1.0.0
Date: Fri, 17 Dec 2021 18:21:25 +0000
Message-ID: <151111.patch.b81a00681f07@nixpkgs.nixlore.dev>
In-Reply-To: <151111@nixpkgs.nixlore.dev>
References: <151111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151111/commits/b81a00681f071519e25f665bb0ae6aae068eef3d
X-GitHub-Login: execat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pry-nav` adds more features to `pry` gem for debugging
---
 pkgs/top-level/ruby-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 3a7c16c08714..105abf8f5174 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2061,6 +2061,17 @@
     };
     version = "1.2.0";
   };
+  pry-nav = {
+    dependencies = ["pry"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0m4km5qq3ibg7j88dsnxhn482cnw331bn14by83fcy549kw5fsv1";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
   public_suffix = {
     groups = ["default"];
     platforms = [];
