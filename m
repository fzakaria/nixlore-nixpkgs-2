From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-geoip: 202209170841 -> 202209220104
Date: Thu, 22 Sep 2022 22:03:44 +0000
Message-ID: <192489.patch.aa1f750498fa@nixpkgs.nixlore.dev>
In-Reply-To: <192489@nixpkgs.nixlore.dev>
References: <192489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192489/commits/aa1f750498fad825cc3586491a2dc1428b5fcd8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/v2ray-geoip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
index de9f2fbcd91f..e870de14d57f 100644
--- a/pkgs/data/misc/v2ray-geoip/default.nix
+++ b/pkgs/data/misc/v2ray-geoip/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "v2ray-geoip";
-  version = "202209170841";
+  version = "202209220104";
 
   src = fetchFromGitHub {
     owner = "v2fly";
     repo = "geoip";
-    rev = "9487b31412243e602ee3332ff3cce63a15906733";
-    sha256 = "sha256-gKzrPBiifC2Lg050tFJynFd6DZ4vzSoPB6wbR4OzMFQ=";
+    rev = "4eaa41ebcfc2aafaa5b363b8efdd867c53e3435b";
+    sha256 = "sha256-B0a6Zqd9WmlwBY6Kj0ZKNjZXzZWaNhRL0tLT0PM+gGA=";
   };
 
   installPhase = ''
