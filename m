From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.system-monitor: Change maintainer to myself
Date: Mon, 18 Oct 2021 23:53:45 +0000
Message-ID: <142156.patch.defa45a3bede@nixpkgs.nixlore.dev>
In-Reply-To: <142156@nixpkgs.nixlore.dev>
References: <142156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142156/commits/defa45a3bede25020b93fad7e4e3da3410b9f9d5
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the previous maintainer’s request.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/desktops/gnome/extensions/system-monitor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/system-monitor/default.nix b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
index 36cd0079d179..d770acfec16f 100644
--- a/pkgs/desktops/gnome/extensions/system-monitor/default.nix
+++ b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Display system informations in gnome shell status bar";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ tiramiseb ];
+    maintainers = with maintainers; [ andersk ];
     homepage = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet";
   };
 }
