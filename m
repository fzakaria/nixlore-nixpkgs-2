From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Update pkgs/applications/video/glaxnimate/default.nix
Date: Mon, 09 Jan 2023 20:53:03 +0000
Message-ID: <209938.patch.d876e38ae24d@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/d876e38ae24db38e8588c65fd3c3e72ad70fbbde
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: tricktron <tgagnaux@gmail.com>
---
 pkgs/applications/video/glaxnimate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index b81ed92c95ca..143c2cbec46e 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -10,6 +10,8 @@
 , qtbase
 , qttools
 , wrapQtAppsHook
+, testers
+, glaxnimate
 }:
 
 stdenv.mkDerivation rec {
