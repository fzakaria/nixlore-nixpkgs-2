From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-packages: add jekyll-archives, jekyll-spaceship
Date: Tue, 11 Apr 2023 09:20:21 +0000
Message-ID: <225719.patch.625944bc8e53@nixpkgs.nixlore.dev>
In-Reply-To: <225719@nixpkgs.nixlore.dev>
References: <225719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225719/commits/625944bc8e53a031e946cf3f7621e736d7aa6754
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #225593, #225594
---
 pkgs/top-level/ruby-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 5c96f9c0372c..474fc3b30402 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1440,6 +1440,17 @@
     };
     version = "3.9.3";
   };
+  jekyll-archives = {
+    dependencies = ["jekyll"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "wKZfmf0nxKW0+AwvcHa+kpaKV62cOAJRuFIZ14+eWTA=";
+      type = "gem";
+    };
+    version = "2.2.1";
+  };
   jekyll-avatar = {
     dependencies = ["jekyll"];
     groups = ["default"];
@@ -1659,6 +1670,17 @@
     };
     version = "1.4.0";
   };
+  jekyll-spaceship = {
+    dependencies = ["jekyll"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "8PtJsaUPdFsng3hVdGDYmDN79rKKlBfx5VglvBG5S5A=";
+      type = "gem";
+    };
+    version = "0.10.2";
+  };
   jekyll-swiss = {
     groups = ["default"];
     platforms = [];
