From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: unstable-2021-03-01 -> unstable-2021-03-08
Date: Sat, 13 Mar 2021 13:00:38 +0000
Message-ID: <116188.patch.242823ac2c86@nixpkgs.nixlore.dev>
In-Reply-To: <116188@nixpkgs.nixlore.dev>
References: <116188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116188/commits/242823ac2c8629830cfa05547d97a6c36f7308f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rust-analyzer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index e9a5150befa3..60a4a7b1cb1d 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -2,10 +2,10 @@
 
 {
   rust-analyzer-unwrapped = callPackage ./generic.nix rec {
-    rev = "2021-03-01";
+    rev = "2021-03-08";
     version = "unstable-${rev}";
-    sha256 = "10x4fk1nxk548cfxrbfvz0kpa2r955d0bcnxxn8k8zmrdqxs3sph";
-    cargoSha256 = "02s6qnq61vifx59hnbaalqmfvp8anfik62y6rzy3rwm1l9r85qrz";
+    sha256 = "sha256-PqYU9WiEXfrVQCmbib2NiUtQnwWg863QoHS+Y0WVZw4=";
+    cargoSha256 = "sha256-fcsbCjFH+EQ5dxeuS0Q/hYyobA7mMcgCekKmUgDX0ig=";
   };
 
   rust-analyzer = callPackage ./wrapper.nix {} {
