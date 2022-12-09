From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: remove qtwebkit dependency
Date: Fri, 09 Dec 2022 11:57:44 +0000
Message-ID: <205291.patch.debd0d05eabd@nixpkgs.nixlore.dev>
In-Reply-To: <205291@nixpkgs.nixlore.dev>
References: <205291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205291/commits/debd0d05eabd70a7bba7886bb85367771811db83
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index e204e04008ca..d1e548e54da2 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -20,7 +20,6 @@
 , qtdeclarative
 , qtwebchannel
 , qtquickcontrols
-, qtwebkit
 , qtwebengine
 , sqlite
 , xorg
@@ -57,7 +56,6 @@ let
     qtdeclarative
     qtwebchannel
     qtquickcontrols
-    qtwebkit
     qtwebengine
     alsa-lib
     dbus
