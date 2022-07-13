From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libgit2: 1.4.3 -> 1.4.4
Date: Wed, 13 Jul 2022 12:17:26 +0000
Message-ID: <181358.patch.693415f9febb@nixpkgs.nixlore.dev>
In-Reply-To: <181358@nixpkgs.nixlore.dev>
References: <181358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181358/commits/693415f9febbdcb68b687b8eb73cc0b6acb66371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgit2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
index 10f3ceaac262..66e980c0c1b2 100644
--- a/pkgs/development/libraries/libgit2/default.nix
+++ b/pkgs/development/libraries/libgit2/default.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libgit2";
-  version = "1.4.3";
+  version = "1.4.4";
   # also check the following packages for updates: python3.pkgs.pygit2 and libgit2-glib
 
   src = fetchFromGitHub {
     owner = "libgit2";
     repo = "libgit2";
     rev = "v${version}";
-    sha256 = "sha256-WnRzH5uMVEStA5ns4GNgMD5YoLQoats9aPLfnz9RoQs=";
+    sha256 = "sha256-uEwxXRBN329p1GqAzYb7HkFqwAfc6nFtBgANxloqdog=";
   };
 
   cmakeFlags = [
