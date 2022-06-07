From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mpv-playlistmanager:_unstable-2021-09-27_=E2=86=92_?= =?utf-8?q?unstable-2022-05-21?=
Date: Tue, 07 Jun 2022 17:25:15 +0000
Message-ID: <176766.patch.eb3c706ecd9e@nixpkgs.nixlore.dev>
In-Reply-To: <176766@nixpkgs.nixlore.dev>
References: <176766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176766/commits/eb3c706ecd9e61f5ff10130ef1f776935c637959
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
index a1179ef7aa3a..6cff848c29b2 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mpv-playlistmanager";
-  version = "unstable-2021-09-27";
+  version = "unstable-2022-05-21";
 
   src = fetchFromGitHub {
     owner = "jonniek";
     repo = "mpv-playlistmanager";
-    rev = "9a759b300c92b55e82be5824fe058e263975741a";
-    sha256 = "qMzDJlouBptwyNdw2ag4VKEtmkQNUlos0USPerBAV/s=";
+    rev = "bc139f779080469840c55504acbbf36a7c9e6427";
+    sha256 = "sha256-70P7QcMucj1isW72Y0I00SWLljvrKd6eMOVG4/5pD70=";
   };
 
   postPatch = ''
