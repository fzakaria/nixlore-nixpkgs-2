From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element: remove piwiki disabling
Date: Mon, 07 Nov 2022 19:21:04 +0000
Message-ID: <200073.patch.3997a524992d@nixpkgs.nixlore.dev>
In-Reply-To: <200073@nixpkgs.nixlore.dev>
References: <200073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200073/commits/3997a524992d207ad1a8178bb526f4921b14106c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Piwiki support got removed half a year ago in
https://github.com/vector-im/element-web/commit/6c375748576f4e991f2ed638de119eb1611fa4b8
---
 .../networking/instant-messengers/element/element-web.nix        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index 864c70f1917b..6af1c2ec738a 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -16,7 +16,6 @@ let
   pinData = lib.importJSON ./pin.json;
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
-    piwik = false; # disable analytics
   };
 
   unwrapped = stdenv.mkDerivation rec {
