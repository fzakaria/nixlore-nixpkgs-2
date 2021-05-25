From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.10.1 -> 0.12.0
Date: Tue, 25 May 2021 09:45:58 +0000
Message-ID: <124361.patch.47cb91e633ae@nixpkgs.nixlore.dev>
In-Reply-To: <124361@nixpkgs.nixlore.dev>
References: <124361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124361/commits/47cb91e633ae6f4b28fb6abc8fc262ae483244cb
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 56553a80e912..53828c32bf39 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.10.1";
+  version = "0.12.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "17x514pwbkzkkrd47a66a4iz3bxrxvm8hk5hphsfbhgzqfnf9iy7";
+    sha256 = "16w1lkc13qaq9zqpyfkpalcsa2050v24klvpghvfxwrriixhl34f";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "03y2fk174rdjvw8wdzwc0hhj0zqwpap7qcga51yhq877rgyxbxir";
+  cargoSha256 = "1xlmycf15j9igraw9s3qh2br46vyhlp128syh57zlssizqbgks16";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
