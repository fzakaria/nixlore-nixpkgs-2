From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:17 +0000
Message-ID: <238429.patch.7b203459c1ca@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/7b203459c1caf8b2f8f89bbe6322cb8da9346937
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index 7a138fbcdb98..3336415f87f2 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -9,9 +9,9 @@ let
   filename = "linux-Miru-${version}.AppImage";
 in
 appimageTools.wrapType2 rec {
+  pname = "miru";
   name = pname;
-  inherit pname;
-  inherit version;
+  version = "3.11.6";
 
   src = fetchurl {
     url = "${homepage}/releases/download/v${version}/${filename}";
