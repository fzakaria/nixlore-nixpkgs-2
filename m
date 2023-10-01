From: "Trevor Richards" <trev@trevdev.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nimPackages.jsony: ~1.1.4 -> 1.1.5
Date: Sun, 01 Oct 2023 05:41:08 +0000
Message-ID: <258340.patch.4035932b0351@nixpkgs.nixlore.dev>
In-Reply-To: <258340@nixpkgs.nixlore.dev>
References: <258340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258340/commits/4035932b035173eb255d61b4189f975250cd616f
X-GitHub-Login: trev-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/jsony/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/jsony/default.nix b/pkgs/development/nim-packages/jsony/default.nix
index 5f9c0f2741c2..525da7928171 100644
--- a/pkgs/development/nim-packages/jsony/default.nix
+++ b/pkgs/development/nim-packages/jsony/default.nix
@@ -2,13 +2,13 @@
 
 buildNimPackage rec {
   pname = "jsony";
-  version = "d0e69bddf83874e15b5c2f52f8b1386ac080b443";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "treeform";
     repo = pname;
     rev = version;
-    sha256 = "1p250wb97nzz2g0vvq6mn521fx7sn1jpk1ralbzqh5q8clh4g7wr";
+    sha256 = "1720iqsxjhqmhw1zhhs7d2ncdz25r8fqadls1p1iry1wfikjlnba";
   };
 
 
