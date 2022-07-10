From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] untrunc-anthwlock: mark as unbroken on darwin
Date: Sun, 10 Jul 2022 04:03:04 +0000
Message-ID: <180924.patch.cf88ead89d55@nixpkgs.nixlore.dev>
In-Reply-To: <180924@nixpkgs.nixlore.dev>
References: <180924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180924/commits/cf88ead89d554904e2b29aef73df98d9bd336523
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by c39770ecc54 (libui: fix typo when installing libs on darwin,
2022-07-09).
---
 pkgs/tools/video/untrunc-anthwlock/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/video/untrunc-anthwlock/default.nix b/pkgs/tools/video/untrunc-anthwlock/default.nix
index 83b56e2f056a..4b950fd0f220 100644
--- a/pkgs/tools/video/untrunc-anthwlock/default.nix
+++ b/pkgs/tools/video/untrunc-anthwlock/default.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Restore a truncated mp4/mov (improved version of ponchio/untrunc)";
     homepage = "https://github.com/anthwlock/untrunc";
     license = licenses.gpl2;
