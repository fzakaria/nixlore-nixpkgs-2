From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: 0.6.8 -> 0.7.0
Date: Sun, 22 Nov 2026 23:36:03 +0000
Message-ID: <591905.patch.67d8eaee7ce1@nixpkgs.nixlore.dev>
In-Reply-To: <591905@nixpkgs.nixlore.dev>
References: <591905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591905/commits/67d8eaee7ce14e3e93acd6a5019cd379ffbde4b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index 43d5338c0ef2..829d360bc7e1 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcat-unwrapped";
-  version = "0.6.8";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "Skardyy";
     repo = "mcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l7b5b/ChXsj1pgEMNjGeqlmSF1NVo14uSDyogf+vO+A=";
+    hash = "sha256-euXV+yBhf5XW+594mCYv+92NkUqKx24dvuOebcNf8u0=";
   };
 
-  cargoHash = "sha256-2iGUe3Wm8wa/8uj1U3U0U4p6jGKUJ4V0M9JMFMvU1j4=";
+  cargoHash = "sha256-+bJAANHsugo9vnAhNOIZFRwIBP6+JgKE0mRixDqQSYI=";
 
   nativeBuildInputs = [
     installShellFiles
