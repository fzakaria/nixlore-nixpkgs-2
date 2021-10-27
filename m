From: "Giang Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] jellyfish: init at 2.3.0
Date: Wed, 27 Oct 2021 01:59:07 +0000
Message-ID: <143066.patch.da6031deace5@nixpkgs.nixlore.dev>
In-Reply-To: <143066@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066/commits/da6031deace5df42f86ab561401da2e2fbfc96f0
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fast multi-threaded k-mer counter, used in bioinformatics.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66697bae74ff..b5031dc941cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6487,6 +6487,8 @@ with pkgs;
 
   jekyll = callPackage ../applications/misc/jekyll { };
 
+  jellyfish = callPackage ../applications/science/biology/jellyfish {};
+
   jfsutils = callPackage ../tools/filesystems/jfsutils { };
 
   jhead = callPackage ../tools/graphics/jhead { };
@@ -33497,6 +33499,4 @@ with pkgs;
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
   zktree = callPackage ../applications/misc/zktree {};
-
-  jellyfish = callPackage ../applications/science/biology/jellyfish {};
 }
