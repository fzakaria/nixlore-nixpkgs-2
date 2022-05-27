From: =?utf-8?b?WXVyaSBBLiBNYXJ0aW5leiBGYWxjw6Nv?= <personal.obnouncing@simplelogin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile: added dbus-next as a dependency
Date: Fri, 27 May 2022 08:38:57 +0000
Message-ID: <174887.patch.41a3ed669bdd@nixpkgs.nixlore.dev>
In-Reply-To: <174887@nixpkgs.nixlore.dev>
References: <174887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174887/commits/41a3ed669bdddac58cee3d0c3425714a45f5c72c
X-GitHub-Login: Maverickzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qtile has been moving to use dbus-next instead of dbus-python. Some widgets needs dbus-next to be able to run.
---
 pkgs/applications/window-managers/qtile/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index d0bec27e215a..93636ae36b01 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -52,6 +52,7 @@ let
       setuptools
       python-dateutil
       dbus-python
+      dbus-next
       mpd2
       psutil
       pyxdg
