From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lunarml:_unstable-2023-06-25_=E2=86=92_unstable-202?= =?utf-8?q?3-07-25?=
Date: Thu, 27 Jul 2023 10:54:31 +0000
Message-ID: <245712.patch.53fb715df19d@nixpkgs.nixlore.dev>
In-Reply-To: <245712@nixpkgs.nixlore.dev>
References: <245712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245712/commits/53fb715df19dc3b5f1a93dcb10f05d84d842c57d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lunarml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
index ff3122ce2198..16e4997993c1 100644
--- a/pkgs/development/compilers/lunarml/default.nix
+++ b/pkgs/development/compilers/lunarml/default.nix
@@ -11,13 +11,13 @@ in
 stdenvNoCC.mkDerivation {
   inherit pname;
 
-  version = "unstable-2023-06-25";
+  version = "unstable-2023-07-25";
 
   src = fetchFromGitHub {
     owner = "minoki";
     repo = "LunarML";
-    rev = "f58f90cf7a2f26340403245907ed183f6a12ab52";
-    sha256 = "djHJfUAPplsejFW9L3fbwTeeWgvR+gKkI8TmwIh8n7E=";
+    rev = "4a5f9c7d42c6b1fcd3d73ab878321f887a153aa7";
+    sha256 = "dpYUXMbYPRvk+t6Cnc4uh8w5MwuPXuKPgZQl2P0EBZU=";
   };
 
   outputs = [ "out" "doc" ];
