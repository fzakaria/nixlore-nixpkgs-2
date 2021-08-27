From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.14.5 -> 0.14.6
Date: Fri, 27 Aug 2021 04:28:10 +0000
Message-ID: <135861.patch.98e397efaaa9@nixpkgs.nixlore.dev>
In-Reply-To: <135861@nixpkgs.nixlore.dev>
References: <135861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135861/commits/98e397efaaa901fef5a7abaee942864e6336f2e5
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index b84da33df40d..d7f21527b1d8 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.14.5";
+  version = "0.14.6";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "00kgxc4pn07p335dl3d53shiyw4f4anw64qc8axz9nspdq734nj5";
+    sha256 = "1i601db28zvxrsvjbsx0p257pcyxm0px82cx3hq49xxgwidk2m6b";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "1wmc4frjllj8dgcg4yw4cigm4mhq807pmp3l3ysi70q490g24gwh";
+  cargoSha256 = "0vsd6nq0rkn85ynn6wxf5hnjijfr64gh7pxyxbmk14v8y5vyg0kc";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
