From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] wiki-js: 2.5.283 -> 2.5.284
Date: Sun, 26 Jun 2022 18:03:02 +0000
Message-ID: <179230.patch.5a01011e2741@nixpkgs.nixlore.dev>
In-Reply-To: <179230@nixpkgs.nixlore.dev>
References: <179230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179230/commits/5a01011e2741fab84ad0952ee77e6d33b8c6eb7a
X-GitHub-Login: garritfra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/requarks/wiki/releases/tag/v2.5.284
(cherry picked from commit 186ba212b5ca0eddf74571b72abf2033c1bd4fbd)
---
 pkgs/servers/web-apps/wiki-js/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
index 75ee013971de..b805afa84e65 100644
--- a/pkgs/servers/web-apps/wiki-js/default.nix
+++ b/pkgs/servers/web-apps/wiki-js/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "wiki-js";
-  version = "2.5.283";
+  version = "2.5.284";
 
   src = fetchurl {
     url = "https://github.com/Requarks/wiki/releases/download/v${version}/${pname}.tar.gz";
-    sha256 = "sha256-dQ1FWZ+WysdsRkbNapKm1psZx35biKrRvTfNklC89e8=";
+    sha256 = "sha256-1kwC9wfx/8yKociV4wqrXRisgp/Ix5F4Iro6dQs1xG0=";
   };
 
   sourceRoot = ".";
