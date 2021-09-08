From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] python3Packages.tensorflow: don't use "sha256:" prefix
Date: Wed, 08 Sep 2021 05:35:24 +0000
Message-ID: <137069.patch.947dc6cbc015@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/947dc6cbc0156e394f22e7db3413239f9803553b
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/clang/default.nix | 4 ++--
 pkgs/development/python-modules/gast/default.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clang/default.nix b/pkgs/development/python-modules/clang/default.nix
index de5b7c451b1b..0cc91907b916 100644
--- a/pkgs/development/python-modules/clang/default.nix
+++ b/pkgs/development/python-modules/clang/default.nix
@@ -2,11 +2,11 @@ self: rec {
   # Used by tensorflow 2.6.0
   clang_5 = self.callPackage ./common.nix {
     version = "5.0";
-    sha256 = "sha256:0fiklmj68x078hzaap46q8jq691f21hzsbyl8idml8m0xnbsxk6f";
+    sha256 = "0fiklmj68x078hzaap46q8jq691f21hzsbyl8idml8m0xnbsxk6f";
   };
   clang_11 = self.callPackage ./common.nix {
     version = "11.0";
-    sha256 = "sha256:1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";
+    sha256 = "1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";
   };
   clang = clang_11;
 }
diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
index 160227c74681..844e6599d25a 100644
--- a/pkgs/development/python-modules/gast/default.nix
+++ b/pkgs/development/python-modules/gast/default.nix
@@ -2,11 +2,11 @@ self: rec {
   # Used by tensorflow 2.6.0
   gast_0_4 = self.callPackage ./common.nix {
     version = "0.4.0";
-    sha256 = "sha256:0zhca08ij3rgrpcr3w385dfiwng129s44wsnmcxg7jhbqpyz2s5y";
+    sha256 = "0zhca08ij3rgrpcr3w385dfiwng129s44wsnmcxg7jhbqpyz2s5y";
   };
   gast_0_5 = self.callPackage ./common.nix {
     version = "0.5.2";
-    sha256 = "sha256:05vysdd9hlivq91xyspsjj560xfsjcsjp8491cl0j4p5b1lsmzxa";
+    sha256 = "05vysdd9hlivq91xyspsjj560xfsjcsjp8491cl0j4p5b1lsmzxa";
   };
   gast = gast_0_5;
 }
