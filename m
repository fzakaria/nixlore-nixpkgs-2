From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v2ray-geoip: 202206230045 -> 202207070057
Date: Sat, 09 Jul 2022 05:48:31 +0000
Message-ID: <180809.patch.b85fe98d49c7@nixpkgs.nixlore.dev>
In-Reply-To: <180809@nixpkgs.nixlore.dev>
References: <180809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180809/commits/b85fe98d49c7a12b925e7ac6a1192a0b03e873fb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/v2ray-geoip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
index e4ab5df75842..790c323e57fc 100644
--- a/pkgs/data/misc/v2ray-geoip/default.nix
+++ b/pkgs/data/misc/v2ray-geoip/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "v2ray-geoip";
-  version = "202206230045";
+  version = "202207070057";
 
   src = fetchFromGitHub {
     owner = "v2fly";
     repo = "geoip";
-    rev = "2e2aba7f3dfb4139e8a882f85350045f2ef522d1";
-    sha256 = "sha256-WFvS51RmkAWivYj0HFAT6S3euJk+GSYLDTN3cmkcCNs=";
+    rev = "cbabee03cf7b7b60b1167a8a14ba1eba9d9dbb77";
+    sha256 = "sha256-bWhsV7+aj75nd8NDeb5D5UjvCChhtXq9lpkaZN41wDk=";
   };
 
   installPhase = ''
