From: "Utkarsh Gupta" <utkarshgupta137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.26.0 -> 18.28.0
Date: Sun, 13 Dec 2026 13:54:35 +0000
Message-ID: <601866.patch.89041a836ddf@nixpkgs.nixlore.dev>
In-Reply-To: <601866@nixpkgs.nixlore.dev>
References: <601866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601866/commits/89041a836ddf2cd2955758568d6a8b2ed87e6df3
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 50906ea2ed6f..7cb452ece704 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atuin";
-  version = "18.26.0";
+  version = "18.28.0";
 
   src = fetchFromGitHub {
     owner = "atuinsh";
     repo = "atuin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7/+0jVkwD/ojZu84YaktMqvutkN3Xc3BAv6bnDjfQY=";
+    hash = "sha256-J2AeVX58Sfl0WgbAJMfhv7OL3vPsF46LpvTyKqZ6KL0=";
   };
 
-  cargoHash = "sha256-VmfU/3mK9uJNr/Gq16YTcw5RHRfWWDnbQvyfyLPbHA8=";
+  cargoHash = "sha256-jStFR1P+qEoUj1ibrV0f6yn1j9zptkEq57o0EORx7dU=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
