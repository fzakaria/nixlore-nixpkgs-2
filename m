From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/midi-trigger/default.nix
Date: Mon, 18 Jul 2022 21:34:33 +0000
Message-ID: <182015.patch.1afba370b9e3@nixpkgs.nixlore.dev>
In-Reply-To: <182015@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015/commits/1afba370b9e34cbee74053af4ae5f1ae4fb78f4d
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midi-trigger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
index 924f280d6e34..9fcf49e5ae66 100644
--- a/pkgs/applications/audio/midi-trigger/default.nix
+++ b/pkgs/applications/audio/midi-trigger/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p -- "$out/lib/lv2"
-    mv -- "$pname".lv2 "$out/lib/lv2"
+    mkdir -p "$out/lib/lv2"
+    mv midi-trigger.lv2 "$out/lib/lv2"
   '';
 
   meta = with lib; {
