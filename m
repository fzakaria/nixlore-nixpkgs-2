From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update 0.15.nix
Date: Fri, 30 Oct 2020 04:35:16 +0000
Message-ID: <102131.patch.d8b101c1248c@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/d8b101c1248c8cb210a15813f057d297d5c30a24
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed unnecessary buildGoPackage.
---
 pkgs/tools/security/step-ca/0.15.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
index dfcd94c10ea1..988f8c64a95a 100644
--- a/pkgs/tools/security/step-ca/0.15.nix
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 let
   sha256 = "01y4wi6j1frfpd6ndwrxw4sr9rwhj8m96mvp76rnszzwgvlydgd4";
   vendorSha256 = "1is4rvga3anmzqqd1bmdw3014lxrvnm19jrfpyvmdqh7pc7cm4i5";
