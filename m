From: "locallycompact" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/development/compilers/neko/default.nix
Date: Sun, 14 Mar 2021 11:11:11 +0000
Message-ID: <116302.patch.2b5a60fd916c@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/2b5a60fd916c2f926e434c8ac52a144a77f24c40
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/compilers/neko/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
index 73a016fd8863..60b1c8888400 100644
--- a/pkgs/development/compilers/neko/default.nix
+++ b/pkgs/development/compilers/neko/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   pname = "neko";
-  version = "v2-3-0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/HaxeFoundation/neko/archive/${version}.tar.gz";
