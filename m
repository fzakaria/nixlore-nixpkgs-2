From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] break editoconfig
Date: Tue, 28 Feb 2023 18:52:18 +0000
Message-ID: <218853.patch.8f8ccecd02dc@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853/commits/8f8ccecd02dc6401fb04d78ecd78424499b28e6c
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nix-init/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
index c60f88022ccc..5545b45ad3d8 100644
--- a/pkgs/tools/nix/nix-init/default.nix
+++ b/pkgs/tools/nix/nix-init/default.nix
@@ -12,7 +12,7 @@
 , callPackage
 , spdx-license-list-data
 }:
-
+  
 rustPlatform.buildRustPackage rec {
   pname = "nix-init";
   version = "0.1.1";
