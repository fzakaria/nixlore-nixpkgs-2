From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-bolero: 0.6.2 -> 0.8.0
Date: Sun, 25 Dec 2022 19:26:19 +0000
Message-ID: <207716.patch.d1eea42a2309@nixpkgs.nixlore.dev>
In-Reply-To: <207716@nixpkgs.nixlore.dev>
References: <207716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207716/commits/d1eea42a230935fa83304829c703d3e100519221
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-bolero/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-bolero/default.nix b/pkgs/development/tools/rust/cargo-bolero/default.nix
index 8ec129c0ecb8..37f22bb925ce 100644
--- a/pkgs/development/tools/rust/cargo-bolero/default.nix
+++ b/pkgs/development/tools/rust/cargo-bolero/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-bolero";
-  version = "0.6.2";
+  version = "0.8.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-fyXXYV5X9t5biw1byWd1B2eQaPxdQPFWe3kVrLth2Ns=";
+    sha256 = "sha256-j6fWCIXfVS5b3NZizhg9pI+kJkWlR1eGUSW9hJO1/mQ=";
   };
 
-  cargoSha256 = "sha256-g8WeDqv5o4GKAd32+SJGLHl/cozWTVrrj1vWwvxX8Bw=";
+  cargoSha256 = "sha256-ycvGw99CcE29axG9UWD0lkQp5kxD6Eguco5Fh9Vfj6E=";
 
   buildInputs = [ libbfd libopcodes libunwind ];
 
