From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] netsurf.libnspsl: 0.1.5 -> 0.1.6
Date: Mon, 24 Aug 2020 13:27:26 +0000
Message-ID: <96177.patch.f0cec2247374@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177/commits/f0cec224737453ed06475d7cf8a71b721acb6caa
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/netsurf/libnspsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/netsurf/libnspsl/default.nix b/pkgs/applications/misc/netsurf/libnspsl/default.nix
index 5ded38d974e0..8cfa4fe12940 100644
--- a/pkgs/applications/misc/netsurf/libnspsl/default.nix
+++ b/pkgs/applications/misc/netsurf/libnspsl/default.nix
@@ -6,11 +6,11 @@ stdenv.mkDerivation rec {
 
   name = "netsurf-${libname}-${version}";
   libname = "libnspsl";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchurl {
     url = "http://download.netsurf-browser.org/libs/releases/${libname}-${version}-src.tar.gz";
-    sha256 = "0siq8zjfxv75i9fw6q5hkaijpdm1w3zskd5qk6vsvz8cqan4vifd";
+    sha256 = "02q28n5i6fwqcz1nn167rb71k1q95mx38mfah6zi1lvqrc2q5ifk";
   };
 
   nativeBuildInputs = [ pkgconfig ];
