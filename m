From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] lxqt: remove qlipper from optional packages
Date: Mon, 18 Apr 2022 01:46:26 +0000
Message-ID: <169144.patch.94209587a3a3@nixpkgs.nixlore.dev>
In-Reply-To: <169144@nixpkgs.nixlore.dev>
References: <169144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169144/commits/94209587a3a35fb678572c2471c4c5c97a3a06c0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qlipper is a third party application that can be used to complement
LXQt, but it is not part of LXQt.
---
 pkgs/desktops/lxqt/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 292ab5922c43..6822b933aa6f 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -101,9 +101,6 @@ let
       qps
       screengrab
 
-      ### Qlipper
-      qlipper
-
       ### Default icon theme
       libsForQt5.oxygen-icons5
 
