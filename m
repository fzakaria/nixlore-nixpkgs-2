From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] gklib: fix version date
Date: Fri, 07 Aug 2026 01:27:21 +0000
Message-ID: <550063.patch.fc7f76fac58a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/fc7f76fac58a8c2a5080bc50ea5a31aba5c8ec2f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KarypisLab/GKlib/commit/6e7951358fd896e2abed7887196b6871aac9f2f8 was made at 2025-07-05
---
 pkgs/by-name/gk/gklib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
index bb3fa4fe1fc3..66dcd9f7bd0a 100644
--- a/pkgs/by-name/gk/gklib/package.nix
+++ b/pkgs/by-name/gk/gklib/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gklib";
-  version = "5.1.1-unstable-2025-07-15";
+  version = "5.1.1-unstable-2025-07-05";
 
   src = fetchFromGitHub {
     owner = "KarypisLab";
