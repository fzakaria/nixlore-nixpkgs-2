From: "4825764518" <100122841+4825764518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-nvfbc: update metadata
Date: Sun, 03 Jul 2022 02:29:36 +0000
Message-ID: <179970.patch.88d8a2a0632d@nixpkgs.nixlore.dev>
In-Reply-To: <179970@nixpkgs.nixlore.dev>
References: <179970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179970/commits/88d8a2a0632d78d149bb314b2f9c80fa67d0be19
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix b/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
index 3ba9285e77f8..4d8ffb831a67 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "OBS Studio source plugin for NVIDIA FBC API";
+    homepage = "https://gitlab.com/fzwoch/obs-nvfbc";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ babbaj ];
     platforms = [ "x86_64-linux" ];
