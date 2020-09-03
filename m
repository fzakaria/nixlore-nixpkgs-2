From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kwin-tiling: fix typo
Date: Thu, 03 Sep 2020 14:19:36 +0000
Message-ID: <97022.patch.31cb1dc75526@nixpkgs.nixlore.dev>
In-Reply-To: <97022@nixpkgs.nixlore.dev>
References: <97022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97022/commits/31cb1dc7552621a7cba2e6a7bc8785c535a9b8a9
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kwin/scripts/tiling.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/kwin/scripts/tiling.nix b/pkgs/desktops/plasma-5/kwin/scripts/tiling.nix
index da424d04da90..8a455cb88826 100644
--- a/pkgs/desktops/plasma-5/kwin/scripts/tiling.nix
+++ b/pkgs/desktops/plasma-5/kwin/scripts/tiling.nix
@@ -31,7 +31,7 @@ mkDerivation rec {
     plasmapkg2 --type kwinscript --install ${src} --packageroot $out/share/kwin/scripts
     install -Dm644 ${src}/metadata.desktop $out/share/kservices5/kwin-script-tiling.desktop
 
-    runHook postInstalll
+    runHook postInstall
   '';
 
   meta = with lib; {
