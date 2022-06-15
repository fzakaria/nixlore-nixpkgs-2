From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotatogram: fix build for now
Date: Wed, 15 Jun 2022 11:22:34 +0000
Message-ID: <177750.patch.7d3f4f0def64@nixpkgs.nixlore.dev>
In-Reply-To: <177750@nixpkgs.nixlore.dev>
References: <177750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177750/commits/7d3f4f0def64ad4a5bae69c54de43a331c00375e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(see previous commit)
---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index a336e048d1e4..19e30dba85cb 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -137,7 +137,8 @@ stdenv.mkDerivation rec {
     qtimageformats
     qtsvg
     lz4
-    xxHash
+    # FIXME: does not build with system xxHash since https://github.com/NixOS/nixpkgs/pull/163279
+    # xxHash
     ffmpeg
     openalSoft
     minizip
