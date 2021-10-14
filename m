From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/tools/cd-dvd/ventoy-bin/default.nix
Date: Thu, 14 Oct 2021 09:29:44 +0000
Message-ID: <141616.patch.76f1d45860d2@nixpkgs.nixlore.dev>
In-Reply-To: <141616@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616/commits/76f1d45860d2650e79d0b8a9a42719fc957279e3
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/cd-dvd/ventoy-bin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
index 08fb05cb1ecc..6a2cdd79db0e 100644
--- a/pkgs/tools/cd-dvd/ventoy-bin/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
@@ -5,8 +5,6 @@
 , withQt5 ? false, qt5
 }:
 
-assert withGtk3 -> gtk3 != null;
-assert withQt5 -> qt5 != null;
 
 with lib;
 
