From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tts: 0.14.0 -> 0.14.3
Date: Tue, 27 Jun 2023 22:48:03 +0000
Message-ID: <240212.patch.f71375250721@nixpkgs.nixlore.dev>
In-Reply-To: <240212@nixpkgs.nixlore.dev>
References: <240212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240212/commits/f713752507217688d7c7494b518e4d22dd0ee8d7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coqui-ai/TTS/releases/tag/v0.14.1
https://github.com/coqui-ai/TTS/releases/tag/v0.14.2
https://github.com/coqui-ai/TTS/releases/tag/v0.14.3
---
 pkgs/tools/audio/tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
index e0eecc958a8f..d4e5a68fa094 100644
--- a/pkgs/tools/audio/tts/default.nix
+++ b/pkgs/tools/audio/tts/default.nix
@@ -15,14 +15,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "tts";
-  version = "0.14.0";
+  version = "0.14.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "coqui-ai";
     repo = "TTS";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AVU4ULz++t9850pYeNrG5HKNvUZcMld4O1/zu697rzk=";
+    hash = "sha256-4LojjH6ft9RfftBBFNWmC2pl/YXfgZCXhkZFsELTgCE=";
   };
 
   postPatch = let
