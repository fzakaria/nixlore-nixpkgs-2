From: "Philipp Joram" <mail@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.cubical: 0.4prec3e097a -> 0.4pre35719e3
Date: Mon, 01 Aug 2022 19:09:05 +0000
Message-ID: <184622.patch.ca0fc78454ff@nixpkgs.nixlore.dev>
In-Reply-To: <184622@nixpkgs.nixlore.dev>
References: <184622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184622/commits/ca0fc78454ff11429f8a5cc9369555bd34ffb77e
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 4cbbf5305094..ad8bc73bd6ec 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "cubical";
-  version = "0.4prec3e097a";
+  version = "0.4pre35719e3";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "agda";
-    rev = "c3e097a98c84083550fa31101346bd42a0501add";
-    sha256 = "101cni2a9xvia1mglb94z61jm8xk9r5kc1sn44cri0qsmk1zbqxs";
+    rev = "35719e3d90b1e71e45478c133e591936453e93fc";
+    sha256 = "sha256-7H/CSSfFEDsonlPUy5fXUfWAb0vqrlclDkbEkFwwV7Q=";
   };
 
   LC_ALL = "en_US.UTF-8";
