From: "Danil" <86075850+dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icecat: removing no dependencies needed
Date: Fri, 02 Jul 2021 06:48:21 +0000
Message-ID: <128943.patch.bdd5ac165920@nixpkgs.nixlore.dev>
In-Reply-To: <128943@nixpkgs.nixlore.dev>
References: <128943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128943/commits/bdd5ac165920f8f292d0f9e697c24b02f69cbdd0
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/icecat-bin/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
index 67f1022cd75d..51d2516edb03 100644
--- a/pkgs/applications/networking/browsers/icecat-bin/default.nix
+++ b/pkgs/applications/networking/browsers/icecat-bin/default.nix
@@ -3,11 +3,8 @@
 , fetchurl
 , autoPatchelfHook
 , wrapGAppsHook
-, flac
 , gnome2
-, harfbuzzFull
 , nss
-, snappy
 , xdg-utils
 , xorg
 , alsa-lib
