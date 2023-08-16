From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-startupitem: fix typo in comment
Date: Wed, 16 Aug 2023 16:04:58 +0000
Message-ID: <249567.patch.04df8d6442db@nixpkgs.nixlore.dev>
In-Reply-To: <249567@nixpkgs.nixlore.dev>
References: <249567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249567/commits/04df8d6442dbada8dfd017135d547575d4814131
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-startupitem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
index da1d4105c89f..94bf07cfbbe4 100644
--- a/pkgs/build-support/make-startupitem/default.nix
+++ b/pkgs/build-support/make-startupitem/default.nix
@@ -1,4 +1,4 @@
-# given a pakcage with a $name.desktop file, makes a copy
+# given a package with a $name.desktop file, makes a copy
 # as autostart item.
 
 {stdenv, lib}:
