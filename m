From: "Daniel Ebbert" <debbert@uni-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] owncloud-client: 2.8.4 -> 2.9.0
Date: Fri, 27 Aug 2021 08:09:08 +0000
Message-ID: <135876.patch.9325822aeda4@nixpkgs.nixlore.dev>
In-Reply-To: <135876@nixpkgs.nixlore.dev>
References: <135876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135876/commits/9325822aeda4945595c33cca3e8ed78e50274c35
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owncloud-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index 34ab19f6e27a..7c9a697243bd 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation rec {
   pname = "owncloud-client";
-  version = "2.8.2.4246";
+  version = "2.9.0.5150";
 
   src = fetchurl {
     url = "https://download.owncloud.com/desktop/ownCloud/stable/${version}/source/ownCloud-${version}.tar.xz";
-    sha256 = "0cc2e5154a1349bd21941ac3c32e8621778a9ff150730a19de2710e22d32fc43";
+    sha256 = "0nf68x840p30yng4fh1nlyiqg40z0rkcv0lskpz8dd4pj1iw5jjs";
   };
 
   nativeBuildInputs = [ pkg-config cmake extra-cmake-modules ];
