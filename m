From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/misc/autoconf/default.nix
Date: Sun, 08 May 2022 22:11:08 +0000
Message-ID: <172103.patch.c92da1d050db@nixpkgs.nixlore.dev>
In-Reply-To: <172103@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103/commits/c92da1d050db548fa8d02a27ae019f9e63eb27d6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/autoconf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 8bcdafa0700b..63302c8ed94b 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -8,7 +8,7 @@
 stdenv.mkDerivation rec {
   pname = "autoconf";
   version = "2.71";
-  outputs = ["out" "doc"];
+  outputs = [ "out" "doc" ];
 
   src = fetchurl {
     url = "mirror://gnu/autoconf/autoconf-${version}.tar.xz";
