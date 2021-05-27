From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.10.1 -> 0.13.0
Date: Thu, 27 May 2021 06:34:36 +0000
Message-ID: <124572.patch.d456d76237ff@nixpkgs.nixlore.dev>
In-Reply-To: <124572@nixpkgs.nixlore.dev>
References: <124572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124572/commits/d456d76237ffbf980bf6b6876ba5ba35f3d2427d
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 56553a80e912..57b906137275 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.10.1";
+  version = "0.13.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "17x514pwbkzkkrd47a66a4iz3bxrxvm8hk5hphsfbhgzqfnf9iy7";
+    sha256 = "0bhw690kq0agdj1421yay8jpd8p155nnq49hyj8q7d1yd3h09si9";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "03y2fk174rdjvw8wdzwc0hhj0zqwpap7qcga51yhq877rgyxbxir";
+  cargoSha256 = "1j6lzwxpkpmgqznhb3xlkkrnp9mz8q8d9j5vhb566pd2dac4k5c0";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
