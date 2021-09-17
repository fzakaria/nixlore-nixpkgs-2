From: "Zak B. Elep" <zakame@zakame.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubyPackages: add ansi
Date: Fri, 17 Sep 2021 07:44:06 +0000
Message-ID: <138240.patch.402e96552f70@nixpkgs.nixlore.dev>
In-Reply-To: <138240@nixpkgs.nixlore.dev>
References: <138240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138240/commits/402e96552f70922935ffc5d32cacc901c132b2b0
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 401fa3c66b0f..a476912cdd7f 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -1,5 +1,6 @@
 source 'https://rubygems.org' do
   gem 'addressable'
+  gem 'ansi'
   gem 'atk'
   gem 'awesome_print'
   gem 'bacon'
