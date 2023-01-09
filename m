From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Update pkgs/applications/video/glaxnimate/default.nix
Date: Mon, 09 Jan 2023 20:52:59 +0000
Message-ID: <209938.patch.4b066af8ff35@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/4b066af8ff35c2ac89b22d9b5acdade268db844e
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/video/glaxnimate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index d2a82c09185b..a1ae001017c9 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -10,7 +10,6 @@
 , qtbase
 , qttools
 , wrapQtAppsHook
-  # Python3
 }:
 
 stdenv.mkDerivation rec {
