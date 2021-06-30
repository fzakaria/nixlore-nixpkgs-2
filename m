From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add stdenv
Date: Wed, 30 Jun 2021 17:58:09 +0000
Message-ID: <128798.patch.464f17e8dbcf@nixpkgs.nixlore.dev>
In-Reply-To: <128798@nixpkgs.nixlore.dev>
References: <128798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128798/commits/464f17e8dbcf2ac166ed3ac4c5a1c820a7dd0f8d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/checkra1n/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/checkra1n/default.nix b/pkgs/development/mobile/checkra1n/default.nix
index 439b28d71e05..5c59bb198bbe 100644
--- a/pkgs/development/mobile/checkra1n/default.nix
+++ b/pkgs/development/mobile/checkra1n/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl }:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "checkra1n";
