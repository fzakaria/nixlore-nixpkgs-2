From: "Potato Hatsue" <1793913507@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fcitx5-with-addons: remove unnecessary qtbase from buildInputs
Date: Sun, 17 Jan 2021 17:10:17 +0000
Message-ID: <109649.patch.a6123808ccfd@nixpkgs.nixlore.dev>
In-Reply-To: <109649@nixpkgs.nixlore.dev>
References: <109649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109649/commits/a6123808ccfd590ed5a3fd9fe4aacb18a1ddb51e
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index ad4fd1fa6173..30b08a13ade4 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -41,7 +41,6 @@ mkDerivation rec {
     qtx11extras
     libxcb
     libXdmcp
-    qtbase
   ];
 
   meta = with lib; {
