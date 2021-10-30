From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/virtualization/spike/default.nix
Date: Sat, 30 Oct 2021 11:24:22 +0000
Message-ID: <143832.patch.bc71dc23699d@nixpkgs.nixlore.dev>
In-Reply-To: <143832@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832/commits/bc71dc23699d5909820d3a1223154bc80834cdf7
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/spike/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
index c300740407ee..6161c006357c 100644
--- a/pkgs/applications/virtualization/spike/default.nix
+++ b/pkgs/applications/virtualization/spike/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, dtc, fetchpatch, which }:
+{ lib, stdenv, fetchgit, dtc, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "spike";
