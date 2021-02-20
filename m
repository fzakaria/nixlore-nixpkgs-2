From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: 2.2.4 -> 2.2.5
Date: Sat, 20 Feb 2021 21:03:28 +0000
Message-ID: <113828.patch.05ab1773cce5@nixpkgs.nixlore.dev>
In-Reply-To: <113828@nixpkgs.nixlore.dev>
References: <113828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113828/commits/05ab1773cce558218428bc62c5df8d8cb5f75d5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fishnet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
index 508068bd2d4b..fd5a78d0c113 100644
--- a/pkgs/servers/fishnet/default.nix
+++ b/pkgs/servers/fishnet/default.nix
@@ -12,16 +12,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "fishnet";
-  version = "2.2.4";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "niklasf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "19dh69b6mqx16195w9d20fah4jl8hhbxm84xq4zwsgl4khmw7zqz";
+    sha256 = "sha256-SAEhb0R2wbo8xk/xknGv29F0/8ZaxTXkwX+l+hRPLj4=";
   };
 
-  cargoSha256 = "0zl2fnmqncyjd52wkn6dddx9lm9ywpw7swy895yq299z2bbbkv3h";
+  cargoSha256 = "sha256-sgSMYWXu8vvNk4jra/aZoCF+2KK5RzzJqKdm9y2AHkM=";
 
   preBuild = ''
     rmdir ./assets
