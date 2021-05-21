From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcltls: remove unused stdenv argument
Date: Fri, 21 May 2021 23:03:13 +0000
Message-ID: <123942.patch.6b7e29c36a67@nixpkgs.nixlore.dev>
In-Reply-To: <123942@nixpkgs.nixlore.dev>
References: <123942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123942/commits/6b7e29c36a678b09c8c75cceebd3a6b6fab92c19
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tcltls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tcltls/default.nix b/pkgs/development/libraries/tcltls/default.nix
index 6b671c4569c4..8883ad5dd440 100644
--- a/pkgs/development/libraries/tcltls/default.nix
+++ b/pkgs/development/libraries/tcltls/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, tcl, openssl }:
+{ lib, fetchurl, tcl, openssl }:
 
 tcl.mkTclDerivation rec {
   pname = "tcltls";
