From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/songrec/default.nix
Date: Mon, 14 Jun 2021 21:10:53 +0000
Message-ID: <126891.patch.b52a59630819@nixpkgs.nixlore.dev>
In-Reply-To: <126891@nixpkgs.nixlore.dev>
References: <126891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126891/commits/b52a5963081950a391d660bbdb767fd9a9bdef78
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/songrec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/songrec/default.nix b/pkgs/applications/audio/songrec/default.nix
index 17bfbc2e6138..ccedb4c069ec 100644
--- a/pkgs/applications/audio/songrec/default.nix
+++ b/pkgs/applications/audio/songrec/default.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ alsa-lib gtk3 openssl ffmpeg ];
 
   postInstall = ''
-    mv packaging/rootfs/usr/share "$out"/share
+    mv packaging/rootfs/usr/share $out/share
   '';
 
   meta = with lib; {
