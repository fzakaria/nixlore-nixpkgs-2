From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kord: 0.4.2 -> 0.5.3
Date: Sun, 26 Mar 2023 04:05:03 +0000
Message-ID: <223190.patch.c6509ac96e18@nixpkgs.nixlore.dev>
In-Reply-To: <223190@nixpkgs.nixlore.dev>
References: <223190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223190/commits/c6509ac96e18d07fcc534e243b1acd896449d4fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kord/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/kord/default.nix b/pkgs/applications/misc/kord/default.nix
index d42025a643bc..d3f93c132c9b 100644
--- a/pkgs/applications/misc/kord/default.nix
+++ b/pkgs/applications/misc/kord/default.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kord";
-  version = "0.4.2";
+  version = "0.5.3";
 
   # kord depends on nightly features
   RUSTC_BOOTSTRAP = 1;
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage rec {
     owner = "twitchax";
     repo = "kord";
     rev = "v${version}";
-    sha256 = "sha256-B/UwnbzXI3ER8IMOVtn0ErVqFrkZXKoL+l7ll1AlzDg=";
+    sha256 = "sha256-DU9yYCNIZEKCmxSpoWvXU2034pv9KlrWU4QoSxwE+8w=";
   };
 
-  cargoHash = "sha256-xhWSycTe72HW3E9meTo4wjOCHDcNq6fUPT6nqHoW9vE=";
+  cargoHash = "sha256-cmb7qeZ6aRoIRs71PlkQ4klSl6fxBPIOhnphX2JkaRk=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ alsa-lib ];
