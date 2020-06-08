From: "Robin Palotai" <palotai.robin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/leveldb/default.nix
Date: Mon, 08 Jun 2020 22:15:17 +0000
Message-ID: <89852.patch.e80c46110652@nixpkgs.nixlore.dev>
In-Reply-To: <89852@nixpkgs.nixlore.dev>
References: <89852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89852/commits/e80c461106520f2d7e4b72cd3231231c2e8f62d7
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To conform to style.

Co-authored-by: Benjamin Hipple <bhipple@protonmail.com>
---
 pkgs/development/libraries/leveldb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
index 3a0b2cef3040..33eca603c267 100644
--- a/pkgs/development/libraries/leveldb/default.nix
+++ b/pkgs/development/libraries/leveldb/default.nix
@@ -1,4 +1,4 @@
-{ snappy, stdenv, fetchFromGitHub, fixDarwinDylibNames }:
+{ stdenv, fetchFromGitHub, fixDarwinDylibNames, snappy }:
 
 stdenv.mkDerivation rec {
   pname = "leveldb";
