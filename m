From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 5.77.1 -> 5.81.1
Date: Sun, 13 Dec 2026 04:55:04 +0000
Message-ID: <601681.patch.9e0fd45093be@nixpkgs.nixlore.dev>
In-Reply-To: <601681@nixpkgs.nixlore.dev>
References: <601681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601681/commits/9e0fd45093be4205b0092e567ea3e69c303e46ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index b3a133b6b5fb..7fd508967c06 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "5.77.1";
+  version = "5.81.1";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U2IXTT8ckQHM5ObOqugLwP80eZ0ba0BlH5t/uTNjVes=";
+    hash = "sha256-gvvJoNUjitj2ZfXVziaASdOV3uXcxVNsGzPkNWOsypY=";
   };
 
-  cargoHash = "sha256-Rs5IFVFUG1s6eJaqh4CliWSTxgHkQQKDJxkP87m5MdE=";
+  cargoHash = "sha256-6G7QzRz1CsDV5JfRBtIxPBsIUwUoSlGB0S9A12IHRmo=";
 
   nativeBuildInputs = [
     pkg-config
