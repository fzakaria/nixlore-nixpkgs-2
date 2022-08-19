From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/wofi-emoji/default.nix
Date: Fri, 19 Aug 2022 19:57:47 +0000
Message-ID: <187494.patch.8fc1fc46c601@nixpkgs.nixlore.dev>
In-Reply-To: <187494@nixpkgs.nixlore.dev>
References: <187494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187494/commits/8fc1fc46c601f8c34122f1f099e7664349bc100a
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wofi-emoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index 8b7622d250c4..cef747d554f9 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace build.sh \
       --replace 'curl ${emojiJSON.url}' 'cat emoji-en-US.json'
-      '';
+  '';
 
   buildPhase = ''
     runHook preBuild
