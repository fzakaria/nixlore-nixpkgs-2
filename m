From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: clean up
Date: Thu, 18 May 2023 02:41:23 +0000
Message-ID: <232543.patch.9402ff9bd55d@nixpkgs.nixlore.dev>
In-Reply-To: <232543@nixpkgs.nixlore.dev>
References: <232543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232543/commits/9402ff9bd55d099186741d682158d7024e5f64e0
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.8.nix | 6 ------
 1 file changed, 6 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobuf/3.8.nix

diff --git a/pkgs/development/libraries/protobuf/3.8.nix b/pkgs/development/libraries/protobuf/3.8.nix
deleted file mode 100644
index fe5ad4b4e02f..000000000000
--- a/pkgs/development/libraries/protobuf/3.8.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic-v3.nix ({
-  version = "3.8.0";
-  sha256 = "0vll02a6k46k720wfh25sl4hdai0130s3ix2l1wh6j1lm9pi7bm8";
-} // args)
