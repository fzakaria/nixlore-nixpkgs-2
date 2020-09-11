From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: 7.3.0 -> 7.3.2
Date: Fri, 11 Sep 2020 16:47:38 +0000
Message-ID: <97791.patch.d44f9f2316ed@nixpkgs.nixlore.dev>
In-Reply-To: <97791@nixpkgs.nixlore.dev>
References: <97791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97791/commits/d44f9f2316ed0eb149b9a87550e53deab08d1e99
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitkraken/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
index dedddb6b39da..827d9539dba6 100644
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gitkraken";
-  version = "7.3.0";
+  version = "7.3.2";
 
   src = fetchzip {
     url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
-    sha256 = "0q9imaka79p3krmcrxvnxzb2gprczybnw8d4y9p4icbmdbyb6h70";
+    sha256 = "0bw75m87qbnnn1gjphik3xcjx2zwczsa37rpr16la1zjhqjl5m7j";
   };
 
   dontBuild = true;
