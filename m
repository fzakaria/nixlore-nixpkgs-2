From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blightmud: 3.5.0 -> 3.6.0
Date: Tue, 15 Feb 2022 08:43:33 +0000
Message-ID: <160120.patch.2babee1d4b6d@nixpkgs.nixlore.dev>
In-Reply-To: <160120@nixpkgs.nixlore.dev>
References: <160120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160120/commits/2babee1d4b6d936229f395a80d4ea1fe77acc517
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/blightmud/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/blightmud/default.nix b/pkgs/games/blightmud/default.nix
index 2e177f169fab..16e9e87ba122 100644
--- a/pkgs/games/blightmud/default.nix
+++ b/pkgs/games/blightmud/default.nix
@@ -3,16 +3,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "blightmud";
-  version = "3.5.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-DaICzwBew90YstV42wiY0IbvR1W4Hm8dzo3xY2qlMGQ=";
+    sha256 = "sha256-ZrlPUz6l4Da4q3yv5rl5LccJhVn0L/lzF7BBZyAhl4k=";
   };
 
-  cargoSha256 = "sha256-BamMTPh+GN9GG4puxyTauPhjCC8heCu1wsgFaw98s9U=";
+  cargoSha256 = "sha256-GcM/zJXI8zoU3yIGO9j1+PeCpdQcLXVxqRC8PKIyf8E=";
 
   buildFeatures = lib.optional withTTS "tts";
 
