From: "farwyler" <1705805+farwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaultwarden: 1.24.0 -> 1.25.0
Date: Mon, 30 May 2022 12:46:06 +0000
Message-ID: <175475.patch.075fdd5248a0@nixpkgs.nixlore.dev>
In-Reply-To: <175475@nixpkgs.nixlore.dev>
References: <175475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175475/commits/075fdd5248a08f81e9ca458f5bd6bbb558b6570a
X-GitHub-Login: farwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vaultwarden/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
index 49e02a4e1c26..c1324ad4a925 100644
--- a/pkgs/tools/security/vaultwarden/default.nix
+++ b/pkgs/tools/security/vaultwarden/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "vaultwarden";
-  version = "1.24.0";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = pname;
     rev = version;
-    sha256 = "sha256-zeMVdsTSp1z8cwebU2N6w7436N8CcI7PzNedDOSvEx4=";
+    sha256 = "sha256-s7ouCEwpI61lpxBHtzFFy7PmFGrnGSi25K75rRnox6M=";
   };
 
-  cargoSha256 = "sha256-Sn6DuzV2OfaywE0W2afRG0h8PfOprqMtZtYM/exGEww=";
+  cargoSha256 = "sha256-LhSHOBNvPpZdZ6zz2r6I7vU5dUo2d0OXacbmN95TrgY=";
 
   postPatch = ''
     # Upstream specifies 1.57; nixpkgs has 1.56 which also produces a working
