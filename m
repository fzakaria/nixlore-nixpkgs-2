From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.10.1 -> 0.11.0
Date: Mon, 24 May 2021 10:33:04 +0000
Message-ID: <124245.patch.1a4500b096e3@nixpkgs.nixlore.dev>
In-Reply-To: <124245@nixpkgs.nixlore.dev>
References: <124245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124245/commits/1a4500b096e39e06a9820fb6aaa4d71a42ae7c6c
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 56553a80e912..11c213f2a5dc 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "17x514pwbkzkkrd47a66a4iz3bxrxvm8hk5hphsfbhgzqfnf9iy7";
+    sha256 = "1rw345zpa1h2gcazx8f8i3dwagabl1l7ja5pkcnzvhvq4d5hn85y";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "03y2fk174rdjvw8wdzwc0hhj0zqwpap7qcga51yhq877rgyxbxir";
+  cargoSha256 = "167dzm0pva99pyd8fmyj3zarr2xix0id21y0h4f10mz88frx3r6q";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
