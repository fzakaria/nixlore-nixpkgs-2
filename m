From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.45.1 -> 0.45.2
Date: Sat, 28 Jan 2023 03:29:41 +0000
Message-ID: <213066.patch.30be8f41431a@nixpkgs.nixlore.dev>
In-Reply-To: <213066@nixpkgs.nixlore.dev>
References: <213066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213066/commits/30be8f41431ac4cc661dd230336438a2ed5fec3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 42efd0e11584..1249993a54b6 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.45.1";
+  version = "0.45.2";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-FfX/+SIJWnSSqTf0yH0xCDWbBdXbzVSoQESHCO5oQ4s=";
+    hash = "sha256-xy6NMPNpUiOBlRd0twU9M80Lbh0NyM66PRFf0DJAu6c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
