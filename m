From: "Petros Angelatos" <petrosagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puppet-lint: 2.3.4 -> 2.4.2
Date: Wed, 10 Nov 2021 14:41:56 +0000
Message-ID: <145362.patch.735f8f9b20c6@nixpkgs.nixlore.dev>
In-Reply-To: <145362@nixpkgs.nixlore.dev>
References: <145362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145362/commits/735f8f9b20c62f186354a9b310bf24c4d225d531
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #145359

Signed-off-by: Petros Angelatos <petrosagg@gmail.com>
---
 pkgs/development/tools/puppet/puppet-lint/Gemfile.lock | 2 +-
 pkgs/development/tools/puppet/puppet-lint/gemset.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock b/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
index 870652b567a4..358d65238583 100644
--- a/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
+++ b/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    puppet-lint (2.3.6)
+    puppet-lint (2.4.2)
 
 PLATFORMS
   ruby
diff --git a/pkgs/development/tools/puppet/puppet-lint/gemset.nix b/pkgs/development/tools/puppet/puppet-lint/gemset.nix
index d42626f1cd59..8624a1db1bed 100644
--- a/pkgs/development/tools/puppet/puppet-lint/gemset.nix
+++ b/pkgs/development/tools/puppet/puppet-lint/gemset.nix
@@ -2,9 +2,9 @@
   puppet-lint = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1wyk2l440d96ps3x127r52n51kqpqi2nzb3xlg92qn6aksqhnkis";
+      sha256 = "1pwpjxxr3wz71yl7jhhaa93fsrr72kz25isjydfhsf1igc9mfj9k";
       type = "gem";
     };
-    version = "2.3.6";
+    version = "2.4.2";
   };
 }
