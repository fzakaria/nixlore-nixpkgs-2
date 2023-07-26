From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linuxPackages.rtl88x2bu: unstable-2023-03-17 -> unstable-2023-07-20
Date: Wed, 26 Jul 2023 00:35:31 +0000
Message-ID: <245464.patch.ec29e4f02c63@nixpkgs.nixlore.dev>
In-Reply-To: <245464@nixpkgs.nixlore.dev>
References: <245464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245464/commits/ec29e4f02c63cadeb098ed777788ec328ebf7c9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/morrownr/88x2bu-20210702/compare/f0a2c9c74045cf2c3701084f389e358f9236fc8c...28bcb8b3eb4a531727c7a48001fa91903492fd1a
(cherry picked from commit af39a65adbcb9bf07ec3175b537143e00f587778)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index eb5a795c933b..5c2aa97048dd 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, kernel, bc }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2023-03-17";
+  version = "${kernel.version}-unstable-2023-07-20";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "88x2bu-20210702";
-    rev = "f0a2c9c74045cf2c3701084f389e358f9236fc8c";
-    sha256 = "sha256-hquLmEOzdBQ6rJld5kkzVw+hXBFb/ZwpBI0eL0rUrkM=";
+    rev = "28bcb8b3eb4a531727c7a48001fa91903492fd1a";
+    sha256 = "sha256-LeCPu9ypJUdKV4lwJIy934g+VqD1S6P0fgnczTI3z7c=";
   };
 
   hardeningDisable = [ "pic" ];
