From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgadmin: use sri-hash in fetchpatch
Date: Sat, 27 Nov 2021 08:22:47 +0000
Message-ID: <147572.patch.bf2a6754216c@nixpkgs.nixlore.dev>
In-Reply-To: <147572@nixpkgs.nixlore.dev>
References: <147572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147572/commits/bf2a6754216c13c7b1df1ad554accc4f712a768c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pgadmin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pgadmin/default.nix b/pkgs/applications/misc/pgadmin/default.nix
index f4981f6d3fb7..729b61db9004 100644
--- a/pkgs/applications/misc/pgadmin/default.nix
+++ b/pkgs/applications/misc/pgadmin/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch {
-      sha256 = "09hp7s3zjz80rpx2j3xyznwswwfxzi70z7c05dzrdk74mqjjpkfk";
+      hash = "sha256-080rJa7kzJZ/K4CdD0783XGuuf2+Dyn6zQB9+Yc+FyY=";
       name = "843344.patch";
       url = "https://sources.debian.net/data/main/p/pgadmin3/1.22.2-1/debian/patches/843344";
     })
