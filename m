From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] schemes: remove vala dep
Date: Sat, 22 Apr 2023 23:33:43 +0000
Message-ID: <227706.patch.399c049fdf3a@nixpkgs.nixlore.dev>
In-Reply-To: <227706@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706/commits/399c049fdf3a731e9f790ffb489d046946ad1bd8
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/schemes/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
index ee0bc0a4af30..8f7b37ac0547 100644
--- a/pkgs/applications/misc/schemes/default.nix
+++ b/pkgs/applications/misc/schemes/default.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-    vala
     pkg-config
     wrapGAppsHook4
     appstream-glib
