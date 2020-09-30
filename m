From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcoap: 4.2.0 -> 4.2.1
Date: Wed, 30 Sep 2020 14:14:08 +0000
Message-ID: <99175.patch.54b39480732e@nixpkgs.nixlore.dev>
In-Reply-To: <99175@nixpkgs.nixlore.dev>
References: <99175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99175/commits/54b39480732e861ddb3bf8275fabca8387bbe6d0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/libcoap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
index d3a3dd6e29af..2448e8a76f35 100644
--- a/pkgs/applications/networking/libcoap/default.nix
+++ b/pkgs/applications/networking/libcoap/default.nix
@@ -1,13 +1,13 @@
 { fetchFromGitHub, automake, autoconf, which, pkgconfig, libtool, stdenv }:
 stdenv.mkDerivation rec {
   pname = "libcoap";
-  version = "4.2.0";
+  version = "4.2.1";
   src = fetchFromGitHub {
     repo = "libcoap";
     owner = "obgm";
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "0mmvkq72i4rda6b7g93qrwg2nwh2rvkq4xw70yppj51hsdrnpfl7";
+    sha256 = "1jkvha52lic13f13hnppizkl80bb2rciayb5hxici0gj6spphgha";
   };
   nativeBuildInputs = [
     automake
