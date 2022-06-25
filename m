From: =?utf-8?q?Tomasz_Ho=C5=82ubowicz?= <alternateved@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-hifi: 4.0.0 -> 4.0.1
Date: Sat, 25 Jun 2022 20:36:21 +0000
Message-ID: <179086.patch.ce4ba2a0f5ca@nixpkgs.nixlore.dev>
In-Reply-To: <179086@nixpkgs.nixlore.dev>
References: <179086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179086/commits/ce4ba2a0f5cab9546211f9bef39aea286e667126
X-GitHub-Login: alternateved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tidal-hifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
index 1befa966d351..09b5c3f410c1 100644
--- a/pkgs/applications/audio/tidal-hifi/default.nix
+++ b/pkgs/applications/audio/tidal-hifi/default.nix
@@ -36,11 +36,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tidal-hifi";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchurl {
     url = "https://github.com/Mastermindzh/tidal-hifi/releases/download/${version}/tidal-hifi_${version}_amd64.deb";
-    sha256 = "19gx9x3v5ywlvg5vyqgj6pghzwinby0i8isavfrix798pfr98j5z";
+    sha256 = "1azxdr2m84ci6ppzy0j17wmza7prlnw055fks6s4i77sjw45rhlq";
   };
 
   nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper ];
