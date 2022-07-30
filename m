From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/data/themes/omni-gtk-theme/default.nix
Date: Sat, 30 Jul 2022 18:29:44 +0000
Message-ID: <184020.patch.b185c607ad8e@nixpkgs.nixlore.dev>
In-Reply-To: <184020@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020/commits/b185c607ad8e3b45e7069478b08b4984624b76ed
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/themes/omni-gtk-theme/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/themes/omni-gtk-theme/default.nix b/pkgs/data/themes/omni-gtk-theme/default.nix
index e7a8397eb9c0..41bf1db435e5 100644
--- a/pkgs/data/themes/omni-gtk-theme/default.nix
+++ b/pkgs/data/themes/omni-gtk-theme/default.nix
@@ -1,8 +1,5 @@
 { lib, stdenv, fetchFromGitHub, gtk-engine-murrine }:
 
-let
-  themeName = "Omni";
-in
 stdenv.mkDerivation {
   pname = "omni-gtk-theme";
   version = "unstable-2021-03-30";
