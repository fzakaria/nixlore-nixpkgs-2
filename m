From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_peazip:_9.9.0_=E2=86=92_9.4.0?=
Date: Tue, 10 Oct 2023 20:07:02 +0000
Message-ID: <260284.patch.df7dd3a91303@nixpkgs.nixlore.dev>
In-Reply-To: <260284@nixpkgs.nixlore.dev>
References: <260284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260284/commits/df7dd3a91303b450ecc5cdfa51c3e1ec0485a67d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tag 9.9.0 was accidentally created and is not an actual release of a new version.
---
 pkgs/tools/archivers/peazip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
index 3dd74e1e7298..b00f7b9d665c 100644
--- a/pkgs/tools/archivers/peazip/default.nix
+++ b/pkgs/tools/archivers/peazip/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "peazip";
-  version = "9.9.0";
+  version = "9.4.0";
 
   src = fetchFromGitHub {
     owner = "peazip";
     repo = pname;
     rev = version;
-    hash = "sha256-1UavigwVp/Gna2BOUECQrn/VQjov8wDw5EdPWX3mpvM=";
+    hash = "sha256-to5VhuTomw33WRWrtSIMF/SD+KVXsUKmSrJ84BNatqw=";
   };
   sourceRoot = "${src.name}/peazip-sources";
 
