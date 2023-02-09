From: "Jake Chvatal" <jakechvatal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add 'cli-ui' dependency
Date: Thu, 09 Feb 2023 22:45:37 +0000
Message-ID: <215589.patch.81d6f7f3a81b@nixpkgs.nixlore.dev>
In-Reply-To: <215589@nixpkgs.nixlore.dev>
References: <215589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215589/commits/81d6f7f3a81b03a10240a8d6a574d7f61080c851
X-GitHub-Login: jakeisnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index d1bf5cf7b69e..0e0414cb3711 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -239,6 +239,17 @@
     };
     version = "3.5.0";
   };
+  cli-ui = {
+    dependencies = [];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "92659f3d4dbee5cdaa3852f3c63d715315b7794b10ea0536ac3001fc65af5a2b";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
   cocoapods = {
     dependencies = ["addressable" "claide" "cocoapods-core" "cocoapods-deintegrate" "cocoapods-downloader" "cocoapods-plugins" "cocoapods-search" "cocoapods-trunk" "cocoapods-try" "colored2" "escape" "fourflusher" "gh_inspector" "molinillo" "nap" "ruby-macho" "xcodeproj"];
     groups = ["default"];
