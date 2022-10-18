From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] BeatSaberModManager: leave link to PR comment for context
Date: Tue, 18 Oct 2022 20:49:27 +0000
Message-ID: <196648.patch.ea570d1ed3a1@nixpkgs.nixlore.dev>
In-Reply-To: <196648@nixpkgs.nixlore.dev>
References: <196648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196648/commits/ea570d1ed3a1779ed48109766998480d7e2a9e87
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/BeatSaberModManager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
index 5f25c4d33392..b8a533ed265b 100644
--- a/pkgs/games/BeatSaberModManager/default.nix
+++ b/pkgs/games/BeatSaberModManager/default.nix
@@ -26,6 +26,7 @@ buildDotnetModule rec {
 
   # This _must_ be specified in the project file and it can only be one so
   # obviously you wouldn't specify it as an upstream project. Typical M$.
+  # https://github.com/NixOS/nixpkgs/pull/196648#discussion_r998709996
   patches = [ ./add-runtime-identifier.patch ];
   postPatch = ''
     substituteInPlace BeatSaberModManager/BeatSaberModManager.csproj \
