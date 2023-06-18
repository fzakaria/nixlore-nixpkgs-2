From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:16 +0000
Message-ID: <238429.patch.3ba99ef9da40@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/3ba99ef9da40b86a3dfe3ef3c83fe81f873edf73
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index c89e635dae56..7a138fbcdb98 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -20,7 +20,7 @@ appimageTools.wrapType2 rec {
 
   extraInstallCommands =
     let
-      contents = appimageTools.extractType2 { name = filename; inherit src; };
+      contents = appimageTools.extractType2 { name = "linux-Miru-${version}.AppImage"; inherit src; };
     in
     ''
       mkdir -p "$out/share/applications"
