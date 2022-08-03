From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jitsi-videobridge: 2.2-9-g8cded16e -> 2.2-22-g42bc1b99
Date: Wed, 03 Aug 2022 16:17:35 +0000
Message-ID: <185033.patch.ae318632bc9e@nixpkgs.nixlore.dev>
In-Reply-To: <185033@nixpkgs.nixlore.dev>
References: <185033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185033/commits/ae318632bc9e6c8c6faf7bc72a9df338bd31ba94
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jitsi-videobridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index 39629639ad81..53db8b7303a8 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.2-9-g8cded16e";
+  version = "2.2-22-g42bc1b99";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "L9h+qYV/W2wPzycfDGC4AXpTl7wlulyt2KryA+Tb/YU=";
+    sha256 = "ZiIeD5NXHMurcoyVnD8RCGuOKRiUDU1AMH57A0s4tAs=";
   };
 in
 stdenv.mkDerivation {
