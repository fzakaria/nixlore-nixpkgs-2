From: "Ben Kelly" <31394095+bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mynewt-newtmgr: remove platform specification
Date: Wed, 14 Sep 2022 21:20:31 +0000
Message-ID: <191233.patch.adb0296e6202@nixpkgs.nixlore.dev>
In-Reply-To: <191233@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233/commits/adb0296e6202db9a92d6515dbe1d5e473cb0e590
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/tools/misc/mynewt-newtmgr/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
index cc660094e8da..671ac9c1b9b9 100644
--- a/pkgs/tools/misc/mynewt-newtmgr/default.nix
+++ b/pkgs/tools/misc/mynewt-newtmgr/default.nix
@@ -28,6 +28,5 @@ buildGoModule rec {
     '';
     license = licenses.asl20;
     maintainers = with maintainers; [ bezmuth ];
-    platforms = platforms.unix;
   };
 }
