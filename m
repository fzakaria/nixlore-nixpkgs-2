From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/nvfancontrol/default.nix
Date: Mon, 31 May 2021 11:44:30 +0000
Message-ID: <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
In-Reply-To: <125070@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070/commits/aee5fce4265e22e0dded7f83e8019f3ee959b3b2
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvfancontrol/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
index c5600d8d772e..2bfdb9896e4a 100644
--- a/pkgs/tools/misc/nvfancontrol/default.nix
+++ b/pkgs/tools/misc/nvfancontrol/default.nix
@@ -20,7 +20,6 @@ rustPlatform.buildRustPackage rec {
     export LIBRARY_PATH=${libXNVCtrl}/lib:${libX11}/lib:${libXext}/lib
   '';
 
-
   meta = with lib; {
     description = "NVidia dynamic fan control for Linux";
     homepage = "https://github.com/foucault/nvfancontrol";
