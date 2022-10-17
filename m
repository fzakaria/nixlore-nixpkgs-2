From: "Timothy Stott" <stott.timothy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubyPackages.tty-option: init at 0.2.0
Date: Mon, 17 Oct 2022 19:49:35 +0000
Message-ID: <196458.patch.9436763c5629@nixpkgs.nixlore.dev>
In-Reply-To: <196458@nixpkgs.nixlore.dev>
References: <196458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196458/commits/9436763c562945a7e32334dbf42186d32cd3b564
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile |  1 +
 pkgs/top-level/ruby-packages.nix                    | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 6dbc6c662e0d..a777e32cdfba 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -144,6 +144,7 @@ gem 'thrift'
 gem 'tilt'
 gem 'tiny_tds'
 gem 'treetop'
+gem 'tty-option'
 gem 'typhoeus'
 gem 'tzinfo'
 gem 'unf_ext'
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 6aaf5cdf3794..5dce28d6e2d2 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3097,6 +3097,16 @@
     };
     version = "1.6.11";
   };
+  tty-option = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xibs7kgbsw401ywfw67wg47fmm7sdcypy85m25af9r2q2hbq7gb";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   typhoeus = {
     dependencies = ["ethon"];
     groups = ["default"];
