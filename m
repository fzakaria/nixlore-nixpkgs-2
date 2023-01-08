From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update pkgs/applications/video/glaxnimate/default.nix
Date: Sun, 08 Jan 2023 10:59:09 +0000
Message-ID: <209669.patch.18d1b617f2c6@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669/commits/18d1b617f2c61d05453920699945cf4c4c2b3134
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/video/glaxnimate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index a1ae001017c9..a514a309fb1d 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
     cmake
     wrapQtAppsHook
   ];
- 
   buildInputs = [
     zlib
     potrace
