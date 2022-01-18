From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oven-media-engine: remove unused ffmpeg_3_4 import
Date: Tue, 18 Jan 2022 22:40:11 +0000
Message-ID: <155537.patch.b7452fee4d29@nixpkgs.nixlore.dev>
In-Reply-To: <155537@nixpkgs.nixlore.dev>
References: <155537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155537/commits/b7452fee4d29326c6f6ba45e1e0a8d93cfe5ecd3
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/oven-media-engine/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/misc/oven-media-engine/default.nix b/pkgs/servers/misc/oven-media-engine/default.nix
index 831d2047b4e6..bc047f6552a6 100644
--- a/pkgs/servers/misc/oven-media-engine/default.nix
+++ b/pkgs/servers/misc/oven-media-engine/default.nix
@@ -2,7 +2,6 @@
 , fetchFromGitHub
 , fetchpatch
 , srt
-, ffmpeg_3_4
 , bc
 , pkg-config
 , perl
