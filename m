From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-downloader: 2.9.0 -> 3.0.0
Date: Wed, 05 Apr 2023 01:26:46 +0000
Message-ID: <224744.patch.db782a2ae591@nixpkgs.nixlore.dev>
In-Reply-To: <224744@nixpkgs.nixlore.dev>
References: <224744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224744/commits/db782a2ae591bfef47b550440254edaff1005ce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/media-downloader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/media-downloader/default.nix b/pkgs/applications/video/media-downloader/default.nix
index ab7f9030faa8..a5125624a9c1 100644
--- a/pkgs/applications/video/media-downloader/default.nix
+++ b/pkgs/applications/video/media-downloader/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "media-downloader";
-  version = "2.9.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "mhogomchungu";
     repo = pname;
     rev = "${version}";
-    sha256 = "sha256-3tVOyIwdGcSVnEJWQWh6HIsjY6uEzWkTs45qf81r/+0=";
+    sha256 = "sha256-2hc/p+rwlM1p+odM6vl5gDOc2wgvpRVqAgod13dNd0I=";
   };
 
   nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];
