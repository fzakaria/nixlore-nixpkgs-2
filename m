From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcl_2_6_13_pre: 2.6.13pre124 -> 2.6.14
Date: Wed, 03 May 2023 10:37:35 +0000
Message-ID: <229641.patch.65ef939c7485@nixpkgs.nixlore.dev>
In-Reply-To: <229641@nixpkgs.nixlore.dev>
References: <229641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229641/commits/65ef939c748592f9503ec488971e5f7e5815ceff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcl/2.6.13-pre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcl/2.6.13-pre.nix b/pkgs/development/compilers/gcl/2.6.13-pre.nix
index 3e11738b462b..ba8e49833f94 100644
--- a/pkgs/development/compilers/gcl/2.6.13-pre.nix
+++ b/pkgs/development/compilers/gcl/2.6.13-pre.nix
@@ -9,10 +9,10 @@ assert stdenv.cc.libc != null ;
 
 stdenv.mkDerivation rec {
   pname = "gcl";
-  version = "2.6.13pre124";
+  version = "2.6.14";
 
   src = fetchgit {
-    sha256 = "sha256-e4cUQlNSfdz+B3urlZ82pf7fTc6aoloUyDDorAUi5kc=";
+    sha256 = "sha256-5/lPAXwLtks4b/z6ceOJddTyO6Vnn2JR1tR567IANa0=";
     url = "https://git.savannah.gnu.org/r/gcl.git";
     rev = "refs/tags/Version_${builtins.replaceStrings ["."] ["_"] version}";
   };
