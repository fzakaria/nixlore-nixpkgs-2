From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] smartmontools: update hash for driverdb
Date: Sat, 13 Mar 2021 09:16:51 +0000
Message-ID: <116157.patch.e9ec41ca3f63@nixpkgs.nixlore.dev>
In-Reply-To: <116157@nixpkgs.nixlore.dev>
References: <116157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116157/commits/e9ec41ca3f63d6accb1ad40c34dc4765b7059dd7
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff /nix/store/nha3hy907rg4769vn3y515nabad7h3lk-smartmontools-drivedb.h /nix/store/svg9bahr914sb0i910znx6vjb6vqqsx1-qsmartmontools-drivedb.h
71c71
<   { "$Id: drivedb.h 5062 2020-06-01 16:07:03Z chrfranke $",
---
>   { "$Id$",

On master this was fixed by
230d58d3 ('smartmontools: update drivedb to r5171')
---
 pkgs/tools/system/smartmontools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 5d9196fcc163..4bdc68019812 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -9,7 +9,7 @@ let
   drivedbBranch = "RELEASE_7_0_DRIVEDB";
   driverdb = fetchurl {
     url    = "https://sourceforge.net/p/smartmontools/code/${dbrev}/tree/branches/${drivedbBranch}/smartmontools/drivedb.h?format=raw";
-    sha256 = "0gggl55h9gq0z846ndhyd7xrpxh8lqfbidblx0598q2wlh9rvlww";
+    sha256 = "0nxr2b0npzm1c919myh3492fcdv0xc4v5wpvsg7pwzdziwr41891";
     name   = "smartmontools-drivedb.h";
   };
 
