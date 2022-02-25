From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-qldb-shell: 2.0.0 -> 2.0.1
Date: Fri, 25 Feb 2022 01:32:04 +0000
Message-ID: <161751.patch.d9ce0db8f750@nixpkgs.nixlore.dev>
In-Reply-To: <161751@nixpkgs.nixlore.dev>
References: <161751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161751/commits/d9ce0db8f7505a77385e0fb3ed864d653ecfd3fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/amazon-qldb-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
index 06fc4d2e90ea..41c5d7ba3f60 100644
--- a/pkgs/development/tools/amazon-qldb-shell/default.nix
+++ b/pkgs/development/tools/amazon-qldb-shell/default.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "amazon-qldb-shell";
-  version = "2.0.0";
+  version = "2.0.1";
   package = rustPlatform.buildRustPackage {
     inherit pname version;
 
@@ -17,13 +17,13 @@ let
       owner = "awslabs";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-Pnm1HxEjjNKpS3tTymtOXxUF7EEnWM+7WBsqeaG8seA=";
+      sha256 = "sha256-aXScqJ1LijMSAy9YkS5QyXtTqxd19lLt3BbyVXlbw8o=";
     };
 
     nativeBuildInputs = [ clang cmake ];
     buildInputs = [ llvmPackages.libclang ];
 
-    cargoSha256 = "sha256-EUqGSKcGnhrdLn8ystaLkkR31RjEvjW6vRzKPMK77e8=";
+    cargoSha256 = "sha256-y3dNEa2U9mwsENPda44zweszlk4UJXGtfeH+er8mi0U=";
 
     LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
 
