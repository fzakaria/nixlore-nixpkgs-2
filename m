From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 30 Sep 2021 07:35:12 +0000
Message-ID: <140008.patch.0fdcbce23dad@nixpkgs.nixlore.dev>
In-Reply-To: <140008@nixpkgs.nixlore.dev>
References: <140008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140008/commits/0fdcbce23dad4455de9c7d389e171a271221098c
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/brise/fetchPackages.nix   | 2 +-
 pkgs/data/misc/rime-data/fetchSchema.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/brise/fetchPackages.nix b/pkgs/data/misc/brise/fetchPackages.nix
index 97b015ed4801..50ad1113aa93 100644
--- a/pkgs/data/misc/brise/fetchPackages.nix
+++ b/pkgs/data/misc/brise/fetchPackages.nix
@@ -5,7 +5,7 @@ ln -sv ${fetchFromGitHub {
   owner = "rime";
   repo = "rime-array";
   rev = "d10f2f8b2aec7c7e736ace01e8a399e5ae5e7c3a";
-  hash = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
+  sha256 = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
 }} array
 ln -sv ${fetchFromGitHub {
   owner = "rime";
diff --git a/pkgs/data/misc/rime-data/fetchSchema.nix b/pkgs/data/misc/rime-data/fetchSchema.nix
index 74092acd5c8c..c2841a9f1e61 100644
--- a/pkgs/data/misc/rime-data/fetchSchema.nix
+++ b/pkgs/data/misc/rime-data/fetchSchema.nix
@@ -6,7 +6,7 @@ ln -sv ${fetchFromGitHub {
   owner = "rime";
   repo = "rime-array";
   rev = "d10f2f8b2aec7c7e736ace01e8a399e5ae5e7c3a";
-  hash = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
+  sha256 = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
 }} package/rime/array
 ln -sv ${fetchFromGitHub {
   owner = "rime";
