From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xstow: 1.0.2 -> 1.1.0
Date: Tue, 02 Aug 2022 08:29:43 +0000
Message-ID: <184775.patch.166498b088b0@nixpkgs.nixlore.dev>
In-Reply-To: <184775@nixpkgs.nixlore.dev>
References: <184775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184775/commits/166498b088b05b0e0cfa95ec672bcc528190d5b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xstow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
index b57b546f947a..079f4e67579d 100644
--- a/pkgs/tools/misc/xstow/default.nix
+++ b/pkgs/tools/misc/xstow/default.nix
@@ -1,11 +1,11 @@
 { stdenv, lib, fetchurl, ncurses }:
 stdenv.mkDerivation rec {
   pname = "xstow";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "6f041f19a5d71667f6a9436d56f5a50646b6b8c055ef5ae0813dcecb35a3c6ef";
+    sha256 = "sha256-wXQ5XSmogAt1torfarrqIU4nBYj69MGM/HBYqeIE+dw=";
   };
 
   buildInputs = [
