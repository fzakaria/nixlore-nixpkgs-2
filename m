From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.itemdb: 1.1.1 -> 1.1.2
Date: Tue, 25 Apr 2023 02:55:00 +0000
Message-ID: <228064.patch.5377072106f3@nixpkgs.nixlore.dev>
In-Reply-To: <228064@nixpkgs.nixlore.dev>
References: <228064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228064/commits/5377072106f3a1edd63fb1b00f74f40ecdac740a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/itemdb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/itemdb/default.nix b/pkgs/development/python-modules/itemdb/default.nix
index f9afc4c5cb36..68fb6d5dc554 100644
--- a/pkgs/development/python-modules/itemdb/default.nix
+++ b/pkgs/development/python-modules/itemdb/default.nix
@@ -5,14 +5,14 @@
 
 buildPythonPackage rec {
   pname = "itemdb";
-  version = "1.1.1";
+  version = "1.1.2";
 
   # PyPI tarball doesn't include tests directory
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0ksad5j91nlbsn0a11clf994qz7r9ijand5hxnjhgd66i9hl3y78";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-s7a+MJLTAcGv2rYRMO2SAlsDYen6Si10qUQOVDFuf6c=";
   };
 
   meta = with lib; {
