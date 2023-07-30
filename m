From: "agostontamas" <43645771+agostontamas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update spotifyd.nix
Date: Sun, 30 Jul 2023 10:37:22 +0000
Message-ID: <246174.patch.db970b376fc8@nixpkgs.nixlore.dev>
In-Reply-To: <246174@nixpkgs.nixlore.dev>
References: <246174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246174/commits/db970b376fc8f50b42b9f2d1aca49e697c7b4e35
X-GitHub-Login: agostontamas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 975be5a87cba..4d5c807c3768 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -11,7 +11,7 @@ let
     else id;
   spotifydConf =
     if cfg.settings != {}
-    then toml.generate "spotify.conf" cfg.settings
+    then toml.generate "spotifyd.conf" cfg.settings
     else warnConfig (pkgs.writeText "spotifyd.conf" cfg.config);
 in
 {
