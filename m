From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] transmission_3: fix build
Date: Wed, 08 Feb 2023 14:21:27 +0000
Message-ID: <215316.patch.ac70c89315d5@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316/commits/ac70c89315d5d187efab877d369324bfe30b03b0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/3.x.nix b/pkgs/applications/networking/p2p/transmission/3.x.nix
index d429079af3f1..905a2909c58d 100644
--- a/pkgs/applications/networking/p2p/transmission/3.x.nix
+++ b/pkgs/applications/networking/p2p/transmission/3.x.nix
@@ -11,7 +11,7 @@
 , zlib
 , pcre
 , libb64
-, libutp
+, libutp_3_3
 , miniupnpc
 , dht
 , libnatpmp
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     pcre
     libb64
-    libutp
+    libutp_3_3
     miniupnpc
     dht
     libnatpmp
