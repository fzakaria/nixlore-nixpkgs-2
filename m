From: "=" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] remove attr_encrypted gem
Date: Sun, 18 Dec 2022 11:08:08 +0000
Message-ID: <206691.patch.14c7bd44711b@nixpkgs.nixlore.dev>
In-Reply-To: <206691@nixpkgs.nixlore.dev>
References: <206691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206691/commits/14c7bd44711b04c05cb78412451005415310b6bd
X-GitHub-Login: iopq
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
