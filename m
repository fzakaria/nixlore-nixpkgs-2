From: "Gabriel Simmer" <g@gmem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] worker-build: newline for Cargo.lock
Date: Mon, 28 Aug 2023 09:12:23 +0000
Message-ID: <251932.patch.8585b051d90d@nixpkgs.nixlore.dev>
In-Reply-To: <251932@nixpkgs.nixlore.dev>
References: <251932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251932/commits/8585b051d90d6c875f64d060707118105bc20647
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/worker-build/Cargo.lock  | 2 +-
 pkgs/development/tools/worker-build/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/worker-build/Cargo.lock b/pkgs/development/tools/worker-build/Cargo.lock
index 946bc14a1e0e7..17c911f4146c8 100644
--- a/pkgs/development/tools/worker-build/Cargo.lock
+++ b/pkgs/development/tools/worker-build/Cargo.lock
@@ -2412,4 +2412,4 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "6d1526bbe5aaeb5eb06885f4d987bcdfa5e23187055de9b83fe00156a821fabc"
 dependencies = [
  "libc",
-]
\ No newline at end of file
+]
diff --git a/pkgs/development/tools/worker-build/default.nix b/pkgs/development/tools/worker-build/default.nix
index 02f011d9e5895..620fd87142ff9 100644
--- a/pkgs/development/tools/worker-build/default.nix
+++ b/pkgs/development/tools/worker-build/default.nix
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage rec {
     owner = "cloudflare";
     repo = "workers-rs";
     rev = "v${version}";
-    sha256 = "sha256-z6m14IbMzgycwnQpA28e4taokDSVpfZOKIRmFIwLjbg=";
+    hash = "sha256-z6m14IbMzgycwnQpA28e4taokDSVpfZOKIRmFIwLjbg=";
   };
 
   cargoLock = {
