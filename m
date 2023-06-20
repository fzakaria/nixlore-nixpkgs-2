From: "kidsan" <8798449+Kidsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kord: 0.5.16 -> 0.6.1
Date: Tue, 20 Jun 2023 07:24:43 +0000
Message-ID: <238717.patch.781d1ac810fb@nixpkgs.nixlore.dev>
In-Reply-To: <238717@nixpkgs.nixlore.dev>
References: <238717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238717/commits/781d1ac810fbf3a340fe723aa6c2b2f627b50d9f
X-GitHub-Login: Kidsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kord/Cargo.lock  | 2 +-
 pkgs/applications/misc/kord/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/kord/Cargo.lock b/pkgs/applications/misc/kord/Cargo.lock
index 13161c2b397a..1d2a4d61c140 100644
--- a/pkgs/applications/misc/kord/Cargo.lock
+++ b/pkgs/applications/misc/kord/Cargo.lock
@@ -1528,7 +1528,7 @@ dependencies = [
 
 [[package]]
 name = "kord"
-version = "0.5.16"
+version = "0.6.1"
 dependencies = [
  "anyhow",
  "async-trait",
diff --git a/pkgs/applications/misc/kord/default.nix b/pkgs/applications/misc/kord/default.nix
index b7d2b434d62e..e49a9c2176c2 100644
--- a/pkgs/applications/misc/kord/default.nix
+++ b/pkgs/applications/misc/kord/default.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kord";
-  version = "0.5.16";
+  version = "0.6.1";
 
   # kord depends on nightly features
   RUSTC_BOOTSTRAP = 1;
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
     owner = "twitchax";
     repo = "kord";
     rev = "v${version}";
-    sha256 = "sha256-gI88fweOT2t+4cj58/mLygtTnue2Ai1QSC5oZf7Xv/g=";
+    sha256 = "sha256-CeMh6yB4fGoxtGLbkQe4OMMvBM0jesyP+8JtU5kCP84=";
   };
 
   cargoLock = {
