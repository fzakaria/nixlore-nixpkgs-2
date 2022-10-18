From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] BeatSaberModManager: add upstream issue link
Date: Tue, 18 Oct 2022 20:49:29 +0000
Message-ID: <196648.patch.8d9532935c5a@nixpkgs.nixlore.dev>
In-Reply-To: <196648@nixpkgs.nixlore.dev>
References: <196648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196648/commits/8d9532935c5a2bc730f962d971a29dde8509696d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/BeatSaberModManager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
index e726644c21dc..eec57d7cf0dd 100644
--- a/pkgs/games/BeatSaberModManager/default.nix
+++ b/pkgs/games/BeatSaberModManager/default.nix
@@ -28,6 +28,7 @@ buildDotnetModule rec {
   # This _must_ be specified in the project file and it can only be one so
   # obviously you wouldn't specify it as an upstream project. Typical M$.
   # https://github.com/NixOS/nixpkgs/pull/196648#discussion_r998709996
+  # https://github.com/affederaffe/BeatSaberModManager/issues/5
   patches = [
     (substituteAll {
       src = ./add-runtime-identifier.patch;
