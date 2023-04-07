From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udpreplay: 1.0.0 -> 1.1.0
Date: Fri, 07 Apr 2023 03:31:40 +0000
Message-ID: <225095.patch.9fc1b4dbfbc4@nixpkgs.nixlore.dev>
In-Reply-To: <225095@nixpkgs.nixlore.dev>
References: <225095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225095/commits/9fc1b4dbfbc4c4627a974d6aaa47f52317cac3f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/udpreplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/udpreplay/default.nix b/pkgs/tools/networking/udpreplay/default.nix
index 2e91e884e6f2..73bbe7933499 100644
--- a/pkgs/tools/networking/udpreplay/default.nix
+++ b/pkgs/tools/networking/udpreplay/default.nix
@@ -1,14 +1,14 @@
 { stdenv, cmake, libpcap, fetchFromGitHub, lib }:
 stdenv.mkDerivation rec {
   pname = "updreplay";
-  version = "1.0.0";
+  version = "1.1.0";
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libpcap ];
   src = fetchFromGitHub {
     owner = "rigtorp";
     repo = "udpreplay";
     rev = "v${version}";
-    hash = "sha256-8cp1RyVBnq3vx2LPkAx7ktmdLo0bSq9UWlbb/DrJxpc=";
+    hash = "sha256-kF9a3pjQbFKf25NKyK7uSq0AAO6JK7QeChLhm9Z3wEA=";
   };
 
   meta = with lib; {
