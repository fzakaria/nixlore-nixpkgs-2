From: "Madeline S" <maddie@cafebabe.date>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/virtualization/uefi-run/default.nix
Date: Sun, 31 Jul 2022 11:12:08 +0000
Message-ID: <184200.patch.a77d7156c598@nixpkgs.nixlore.dev>
In-Reply-To: <184200@nixpkgs.nixlore.dev>
References: <184200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184200/commits/a77d7156c5980aa4a3d391e88892ea948b9c2617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/virtualization/uefi-run/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/virtualization/uefi-run/default.nix b/pkgs/tools/virtualization/uefi-run/default.nix
index d0d9a3393d8f..8174f8980897 100644
--- a/pkgs/tools/virtualization/uefi-run/default.nix
+++ b/pkgs/tools/virtualization/uefi-run/default.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage rec {
     repo = pname;
     rev = "v${version}";
     sha256 = "sha256-fwzWdOinW/ECVI/65pPB1shxPdl2nZThAqlg8wlWg/g=";
-    name = "${pname}-git-v${version}";
   };
 
   cargoSha256 = "sha256-c+wzMzTkG0FpfQ1rZ8e9dn0ez12vmoecrtNeFk90sdQ=";
