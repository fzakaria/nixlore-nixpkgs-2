From: "kidsan" <8798449+Kidsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kord: 0.4.2 -> 0.5.1
Date: Mon, 06 Mar 2023 15:59:38 +0000
Message-ID: <219848.patch.814fa297a4dc@nixpkgs.nixlore.dev>
In-Reply-To: <219848@nixpkgs.nixlore.dev>
References: <219848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219848/commits/814fa297a4dc92ff0e7d7cb2e8e159b362fca5ea
X-GitHub-Login: Kidsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kord/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/kord/default.nix b/pkgs/applications/misc/kord/default.nix
index d42025a643bc..92452038ad80 100644
--- a/pkgs/applications/misc/kord/default.nix
+++ b/pkgs/applications/misc/kord/default.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kord";
-  version = "0.4.2";
+  version = "0.5.1";
 
   # kord depends on nightly features
   RUSTC_BOOTSTRAP = 1;
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-B/UwnbzXI3ER8IMOVtn0ErVqFrkZXKoL+l7ll1AlzDg=";
   };
 
-  cargoHash = "sha256-xhWSycTe72HW3E9meTo4wjOCHDcNq6fUPT6nqHoW9vE=";
+  cargoHash = "sha256-aemrdTEVP/VEF8CclruI7aIx/F2CfMFgPCzVwL9EYaM=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ alsa-lib ];
