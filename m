From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naproche: 0.1.0.0 -> 2022-04-19
Date: Wed, 20 Apr 2022 06:03:47 +0000
Message-ID: <169400.patch.2e52d5c892e0@nixpkgs.nixlore.dev>
In-Reply-To: <169400@nixpkgs.nixlore.dev>
References: <169400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169400/commits/2e52d5c892e03a9f9d61d2479b10c908d9bdec39
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build with GHC 9
---
 pkgs/applications/science/logic/naproche/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
index 5e286a9b57e3..047ed73262ee 100644
--- a/pkgs/applications/science/logic/naproche/default.nix
+++ b/pkgs/applications/science/logic/naproche/default.nix
@@ -2,13 +2,13 @@
 
 with haskellPackages; mkDerivation {
   pname = "Naproche-SAD";
-  version = "0.1.0.0";
+  version = "2022-04-19";
 
   src = fetchFromGitHub {
     owner = "naproche";
     repo = "naproche";
-    rev = "d39cea85ace04d5b3775fde9972a33886799bfe6";
-    sha256 = "1zqrldmxkzbyg9bssrbwb00zic29904igcipaz1m9al0456yjnkf";
+    rev = "2514c04e715395b7a839e11b63046eafb9c6a1da";
+    sha256 = "1bdgyk4fk65xi7n778rbgddpg4zhggj8wjslxbizrzi81my9a3vm";
   };
 
   isExecutable = true;
