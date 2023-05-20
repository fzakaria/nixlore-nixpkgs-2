From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litehtml: 0.6 -> 0.8
Date: Sat, 20 May 2023 08:15:44 +0000
Message-ID: <232970.patch.94d7813a2a09@nixpkgs.nixlore.dev>
In-Reply-To: <232970@nixpkgs.nixlore.dev>
References: <232970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232970/commits/94d7813a2a0974f81050bd45b8dcd3c9b2f80f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/litehtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
index 3927f7cce4a5..e45fe6ea7151 100644
--- a/pkgs/development/libraries/litehtml/default.nix
+++ b/pkgs/development/libraries/litehtml/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "litehtml";
-  version = "0.6";
+  version = "0.8";
 
   src = fetchFromGitHub {
     owner = "litehtml";
     repo = "litehtml";
     rev = "v${version}";
-    hash = "sha256-9571d3k8RkzEpMWPuIejZ7njLmYstSwFUaSqT3sk6uQ=";
+    hash = "sha256-4zMVCLizcpVopa9BMW0DlCafEFRd/ig/B1STGSlA4oE=";
   };
 
   # Don't search for non-existant gumbo cmake config
