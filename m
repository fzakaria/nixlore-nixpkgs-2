From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/rymcast/default.nix
Date: Thu, 20 May 2021 20:39:28 +0000
Message-ID: <123830.patch.b8b78dfcc91e@nixpkgs.nixlore.dev>
In-Reply-To: <123830@nixpkgs.nixlore.dev>
References: <123830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123830/commits/b8b78dfcc91e1b9c03eb1d0488a3a5999922788c
X-GitHub-Login: astsmtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rymcast/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/rymcast/default.nix b/pkgs/applications/audio/rymcast/default.nix
index 2ea6f0d9b863..9f63dbe7bc27 100644
--- a/pkgs/applications/audio/rymcast/default.nix
+++ b/pkgs/applications/audio/rymcast/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
     cp RYMCast "$out/bin/"
     wrapProgram "$out/bin/RYMCast" \
-        --set PATH "${lib.makeBinPath [ zenity ]}"
+      --set PATH "${lib.makeBinPath [ zenity ]}"
   '';
 
   meta = with lib; {
