From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoom.us (darwin): 5.11.0.8323 -> 5.11.1.8356
Date: Wed, 22 Jun 2022 16:41:43 +0000
Message-ID: <178597.patch.e5d82bf2e69c@nixpkgs.nixlore.dev>
In-Reply-To: <178597@nixpkgs.nixlore.dev>
References: <178597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178597/commits/e5d82bf2e69cb53a88eae365be91b0c62e54a4ba
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index bee1cb6ee0c4..2d6d297d488b 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -44,19 +44,19 @@ let
 
   # Zoom versions are released at different times for each platform
   version = {
-    aarch64-darwin = "5.11.0.8323";
-    x86_64-darwin = "5.11.0.8323";
+    aarch64-darwin = "5.11.1.8356";
+    x86_64-darwin = "5.11.1.8356";
     x86_64-linux = "5.10.6.3192";
    }.${system} or throwSystem;
 
   srcs = {
     aarch64-darwin = fetchurl {
        url = "https://zoom.us/client/${version}/Zoom.pkg?archType=arm64";
-       sha256 = "0ncry393mw7cz123fbq4n41zlvdf6wp95a64vxh9kwwb6xhf6rp5";
+       sha256 = "0cwplzza8vv4nzxf35i2p4gfnna4dpgp0ddqbpdxl8cxrikq5rji";
     };
     x86_64-darwin = fetchurl {
       url = "https://zoom.us/client/${version}/Zoom.pkg";
-      sha256 = "06p2cycj7d5nlw634m90680qb0yvdbz23zgyr9d414zji9d6v994";
+      sha256 = "12s4z80n1qk1vcp5vppabj6fxanm4q7pjj7mggalmjbj6984fsza";
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
