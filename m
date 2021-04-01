From: "rowanG077" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: disable spaceNav by default due to segfault
Date: Thu, 01 Apr 2021 14:07:25 +0000
Message-ID: <118252.patch.1e7d28b7bbc8@nixpkgs.nixlore.dev>
In-Reply-To: <118252@nixpkgs.nixlore.dev>
References: <118252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118252/commits/1e7d28b7bbc8b2ef280640f26d92fad1b348f5af
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 56994e172114..473415788625 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -35,7 +35,7 @@
 , scipy
 , shiboken2
 , soqt
-, spaceNavSupport ? true
+, spaceNavSupport ? false
 , swig
 , vtk
 , wrapQtAppsHook
