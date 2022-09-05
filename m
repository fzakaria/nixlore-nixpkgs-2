From: "Nate" <96147421+0xperp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] updated all-packages.nix with solana-vvalidator
Date: Mon, 05 Sep 2022 15:23:39 +0000
Message-ID: <189872.patch.6de32b963f33@nixpkgs.nixlore.dev>
In-Reply-To: <189872@nixpkgs.nixlore.dev>
References: <189872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189872/commits/6de32b963f33e753798144dba41a0514382242c3
X-GitHub-Login: 0xperp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2521db199e2..57737810a481 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32526,6 +32526,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) IOKit Security AppKit;
   };
 
+  solana-validator = callPackage ../applications/blockchains/solana-validator {
+    inherit (darwin.apple_sdk.frameworks) IOKit Security AppKit;
+  };
+
   snarkos = callPackage ../applications/blockchains/snarkos {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
