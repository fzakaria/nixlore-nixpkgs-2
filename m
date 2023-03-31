From: "Charles Zhang" <chzh4769@colorado.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/anki/bin.nix
Date: Fri, 31 Mar 2023 19:51:37 +0000
Message-ID: <224124.patch.5f2678d7d3df@nixpkgs.nixlore.dev>
In-Reply-To: <224124@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124/commits/5f2678d7d3dff2956b53fcd69c8dd22ac39e8521
X-GitHub-Login: chz101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Norbert Melzer <timmelzer@gmail.com>
---
 pkgs/games/anki/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index d824475f8fd8..76da2825571a 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -57,7 +57,7 @@ let
     targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
 
     runScript = writeShellScript "anki-wrapper.sh" ''
-      exec ${unpacked}/bin/anki ${ lib.strings.escapeShellArg commandLineArgs }
+      exec ${unpacked}/bin/anki ${ lib.strings.escapeShellArgs commandLineArgs }
     '';
 
     extraInstallCommands = ''
