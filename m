From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] viper4linux-gui: Spell "preInstall" correctly
Date: Wed, 24 May 2023 17:14:16 +0000
Message-ID: <233854.patch.e02600159dc3@nixpkgs.nixlore.dev>
In-Reply-To: <233854@nixpkgs.nixlore.dev>
References: <233854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233854/commits/e02600159dc34dc875b49d548d861dca7f5fb064
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/viper4linux-gui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/viper4linux-gui/default.nix b/pkgs/applications/audio/viper4linux-gui/default.nix
index be495aa9c93b..ee8593c8e620 100644
--- a/pkgs/applications/audio/viper4linux-gui/default.nix
+++ b/pkgs/applications/audio/viper4linux-gui/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    runHook preInstalli
+    runHook preInstall
     install -D V4L_Frontend $out/bin/viper-gui
     install -D icons/viper.png $out/share/icons/viper.png
     runHook postInstall
