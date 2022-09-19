From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nil: unstable-2022-09-10 -> unstable-2022-09-19
Date: Mon, 19 Sep 2022 13:24:14 +0000
Message-ID: <191921.patch.30385ad6fce6@nixpkgs.nixlore.dev>
In-Reply-To: <191921@nixpkgs.nixlore.dev>
References: <191921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191921/commits/30385ad6fce682fd508edd8ffbb3051133ea847d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/nil/default.nix b/pkgs/development/tools/nil/default.nix
index 72684f89e1d4..f32f4693ed2f 100644
--- a/pkgs/development/tools/nil/default.nix
+++ b/pkgs/development/tools/nil/default.nix
@@ -1,7 +1,7 @@
 { lib, rustPlatform, fetchFromGitHub }:
 
 let
-  date = "2022-09-10";
+  date = "2022-09-19";
 in
 
 rustPlatform.buildRustPackage rec {
@@ -12,10 +12,10 @@ rustPlatform.buildRustPackage rec {
     owner = "oxalica";
     repo = pname;
     rev = date;
-    sha256 = "sha256-yqg46An5TPl6wsv5xflK4T90fTho4KXIILoV71jSl28=";
+    sha256 = "sha256-WdBRfp0shz6Xhwx0fEUQwROK52XNDTkmhC2xkdT+INA=";
   };
 
-  cargoSha256 = "sha256-MabVHbNGWpeUztwedXRXHBfgEostxk0aWpGCHlpnhJo=";
+  cargoSha256 = "sha256-J1CRe5xPl428mwOO4kDxLyPBc0mtzl3iU4mUqW5d4+E=";
 
   CFG_DATE = date;
 
