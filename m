From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sil-abyssinica: 2.100 -> 2.200
Date: Fri, 09 Dec 2022 13:10:27 +0000
Message-ID: <205303.patch.6991f728e9a6@nixpkgs.nixlore.dev>
In-Reply-To: <205303@nixpkgs.nixlore.dev>
References: <205303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205303/commits/6991f728e9a65e79d85a424c2d6d61f92940d9c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/sil-abyssinica/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/sil-abyssinica/default.nix b/pkgs/data/fonts/sil-abyssinica/default.nix
index 7cefdf077610..b61af144dcc0 100644
--- a/pkgs/data/fonts/sil-abyssinica/default.nix
+++ b/pkgs/data/fonts/sil-abyssinica/default.nix
@@ -1,12 +1,12 @@
 { fetchzip, lib }:
 
 let
-  version = "2.100";
+  version = "2.200";
 in
 fetchzip rec {
   name = "sil-abyssinica-${version}";
   url = "https://software.sil.org/downloads/r/abyssinica/AbyssinicaSIL-${version}.zip";
-  sha256 = "sha256-06olbIdSlhJ4hgblzzabqIs57FpsyWIdPDFXb9vK31A=";
+  sha256 = "sha256-Kvswqzw8remcu36QaVjeyk03cR4wW5BKQMDihiaxJoE=";
 
   postFetch = ''
     rm -rf $out/web
