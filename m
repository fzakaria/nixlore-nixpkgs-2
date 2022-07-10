From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] untrunc-anthwlock: mark as unbroken on darwin
Date: Sun, 10 Jul 2022 18:10:54 +0000
Message-ID: <181006.patch.a132219e1899@nixpkgs.nixlore.dev>
In-Reply-To: <181006@nixpkgs.nixlore.dev>
References: <181006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181006/commits/a132219e189953ec0396e7ad090ee39edabde62f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by c39770ecc54 (libui: fix typo when installing libs on darwin,
2022-07-09).

(cherry picked from commit cf88ead89d554904e2b29aef73df98d9bd336523)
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
