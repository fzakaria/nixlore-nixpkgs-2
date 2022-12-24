From: "Daneo Van Overloop" <7900887+daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lensfun: 0.3.95 -> 0.3.3
Date: Sat, 24 Dec 2022 08:21:38 +0000
Message-ID: <207531.patch.1ccf1907245a@nixpkgs.nixlore.dev>
In-Reply-To: <207531@nixpkgs.nixlore.dev>
References: <207531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207531/commits/1ccf1907245acc6597a1892161c7f4c6837ddec3
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite 0.3.3 being lower than 0.3.95, this is actually a higher
release. This results in the latest lensfun version being available.

See https://github.com/lensfun/lensfun/compare/v0.3.95...v0.3.3 for
more details.
---
 pkgs/development/libraries/lensfun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
index a889e5358a50..8a6c2c7893ae 100644
--- a/pkgs/development/libraries/lensfun/default.nix
+++ b/pkgs/development/libraries/lensfun/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, glib, zlib, libpng, cmake }:
 
 let
-  version = "0.3.95";
+  version = "0.3.3";
   pname = "lensfun";
 
   # Fetch a more recent version of the repo containing a more recent lens
