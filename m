From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] appimage: remove ancient gst dep
Date: Wed, 02 Sep 2020 00:26:27 +0000
Message-ID: <96939.patch.d2d24c9a2bb2@nixpkgs.nixlore.dev>
In-Reply-To: <96939@nixpkgs.nixlore.dev>
References: <96939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96939/commits/d2d24c9a2bb26c0bd003d6fb7651bf9447d5595e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is insecure and broken
---
 pkgs/build-support/appimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index f15ce80d6d9c..e6014e35aef9 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -163,7 +163,6 @@ rec {
       SDL_mixer
       SDL2_ttf
       SDL2_mixer
-      gstreamer
       libappindicator-gtk2
       libcaca
       libcanberra
