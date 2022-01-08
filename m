From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.imap-backup: init at 4.1.2
Date: Sat, 08 Jan 2022 19:14:46 +0000
Message-ID: <154034.patch.d8f76b3b86b6@nixpkgs.nixlore.dev>
In-Reply-To: <154034@nixpkgs.nixlore.dev>
References: <154034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154034/commits/d8f76b3b86b61dadbf2c8435154355bdc69dc129
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 3a7c16c08714..6b0aedbafba2 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1311,6 +1311,17 @@
     };
     version = "0.1.4";
   };
+  imap-backup = {
+    dependencies = ["highline" "mail" "os" "rake" "thor"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "sha256-rdhY5MKSS6mtgoh+OJ6fNx66vs4Ul2OATY7jNkuyxnc=";
+      type = "gem";
+    };
+    version = "4.1.2";
+  };
   jaro_winkler = {
     groups = ["default"];
     platforms = [];
@@ -1914,6 +1925,16 @@
     };
     version = "1.0.1";
   };
+  os = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "sha256-V4FtajNOe9au0Ej0sDCCJsX7AnQztn2QqatDXzUQjT8=";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
   osx_keychain = {
     dependencies = ["RubyInline"];
     groups = ["default"];
