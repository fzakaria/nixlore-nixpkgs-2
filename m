From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mtxclient: 0.8.2 -> 0.9.0
Date: Fri, 13 Jan 2023 00:18:10 +0000
Message-ID: <210457.patch.fe1f0d75c199@nixpkgs.nixlore.dev>
In-Reply-To: <210457@nixpkgs.nixlore.dev>
References: <210457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210457/commits/fe1f0d75c1991c13053bef5b3ea0eefe24be947a
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mtxclient/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
index 7f4585c640e1..f91c491e4650 100644
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ b/pkgs/development/libraries/mtxclient/default.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , openssl
 , olm
+, re2
 , spdlog
 , nlohmann_json
 , coeurl
@@ -14,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mtxclient";
-  version = "0.8.2";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "mtxclient";
     rev = "v${version}";
-    sha256 = "sha256-x2c+wZWAWYoKxSqEezoInw3SwcGo9dQNDvuq7racLBA=";
+    sha256 = "sha256-39tdTY2emN3/FxZxwl6dcQn1bOgybws166wqFPJl68M=";
   };
 
   postPatch = ''
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     nlohmann_json
     openssl
     olm
+    re2
     coeurl
     libevent
     curl
