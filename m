From: "Creator54" <hi.creator54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/video/ani-cli/default.nix
Date: Sun, 03 Jul 2022 18:51:41 +0000
Message-ID: <180037.patch.18dcd54c100d@nixpkgs.nixlore.dev>
In-Reply-To: <180037@nixpkgs.nixlore.dev>
References: <180037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180037/commits/18dcd54c100d87ff07260575b755cf8d43797bd7
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/ani-cli/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index d2c92b50122b..7d51307cddce 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -36,7 +36,6 @@ stdenvNoCC.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 gawk ffmpeg ]}
 
     runHook postInstall
-
   '';
 
   meta = with lib; {
