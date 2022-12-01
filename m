From: "=" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove attr_encrypted gem
Date: Thu, 01 Dec 2022 18:10:26 +0000
Message-ID: <203975.patch.3f6337f42aa3@nixpkgs.nixlore.dev>
In-Reply-To: <203975@nixpkgs.nixlore.dev>
References: <203975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203975/commits/3f6337f42aa3eaf79e32a133d15ff17ca19db08e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ac49afb5bbdf7f46df83a4cc775df68cc903ca6)
---
 .../version-management/gitlab/rubyEnv/gemset.nix             | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
index 7512104eef8c..54d4cfb85aab 100644
--- a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
@@ -290,9 +290,6 @@
     };
     version = "0.2.0";
   };
-  attr_encrypted = {
-    dependencies = ["encryptor"];
-  };
   attr_required = {
     groups = ["default"];
     platforms = [];
@@ -1096,7 +1093,7 @@
     version = "4.8.1";
   };
   devise-two-factor = {
-    dependencies = ["activesupport" "attr_encrypted" "devise" "railties" "rotp"];
+    dependencies = ["activesupport" "devise" "railties" "rotp"];
     groups = ["default"];
     platforms = [];
     source = {
