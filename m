From: "locallycompact" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/development/compilers/neko/default.nix
Date: Sun, 14 Mar 2021 11:11:15 +0000
Message-ID: <116302.patch.94d7884fb648@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/94d7884fb648023deb84c3df258fc4072a02881f
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/compilers/neko/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
index 60b1c8888400..f5a96118a1d3 100644
--- a/pkgs/development/compilers/neko/default.nix
+++ b/pkgs/development/compilers/neko/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "2.3.0";
 
   src = fetchurl {
-    url = "https://github.com/HaxeFoundation/neko/archive/${version}.tar.gz";
+    url = "https://github.com/HaxeFoundation/neko/archive/v${builtins.replaceStrings [ "." ] [ "-" ] version}.tar.gz";
     sha256 = "sha256-hQ5+MXva8k7WUu/v+JwcshOAyhnyDmiilshPa61O6ZU=";
   };
 
