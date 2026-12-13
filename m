From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rpm: 6.1.0 -> 6.1.1
Date: Sun, 13 Dec 2026 01:14:05 +0000
Message-ID: <601625.patch.c76115f7a267@nixpkgs.nixlore.dev>
In-Reply-To: <601625@nixpkgs.nixlore.dev>
References: <601625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601625/commits/c76115f7a267c53cc88cf1ef0eb93e503536ba25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpm/package.nix b/pkgs/by-name/rp/rpm/package.nix
index 17d1250d8076..47daead98253 100644
--- a/pkgs/by-name/rp/rpm/package.nix
+++ b/pkgs/by-name/rp/rpm/package.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpm";
-  version = "6.1.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "rpm";
     tag = "rpm-${finalAttrs.version}-release";
-    hash = "sha256-+ugPW3dJ2qULYTIkgS1g6MU5otnF26SJe8ltsFrpUiE=";
+    hash = "sha256-hsAqFtR8kxbW5hL4nTsFsVVXf2/Q3vgQyfmSwXT99Yg=";
   };
 
   postPatch = ''
