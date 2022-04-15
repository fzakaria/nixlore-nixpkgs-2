From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] lv2: move python3 to nativeBuildInputs
Date: Fri, 15 Apr 2022 20:55:06 +0000
Message-ID: <168830.patch.7283c8f31b42@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/7283c8f31b42a16b847aa6fe1535aefcfb2329bc
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lv2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
index d0ef2e65c598..8f57bf0d04f1 100644
--- a/pkgs/development/libraries/audio/lv2/default.nix
+++ b/pkgs/development/libraries/audio/lv2/default.nix
@@ -22,11 +22,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     wafHook
+    python3
   ];
 
   buildInputs = [
     libsndfile
-    python3
   ];
 
   wafConfigureFlags = [
