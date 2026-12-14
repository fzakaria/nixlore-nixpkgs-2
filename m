From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.audio: 2.0.12 -> 2.0.13
Date: Mon, 14 Dec 2026 03:46:58 +0000
Message-ID: <602173.patch.c3c54ef2a84e@nixpkgs.nixlore.dev>
In-Reply-To: <602173@nixpkgs.nixlore.dev>
References: <602173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602173/commits/c3c54ef2a84e866bf3bca03b17d9d44d1ab918e0
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/audio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/audio/default.nix b/pkgs/development/octave-modules/audio/default.nix
index efd06c62dadf..d25afb0d170c 100644
--- a/pkgs/development/octave-modules/audio/default.nix
+++ b/pkgs/development/octave-modules/audio/default.nix
@@ -12,13 +12,13 @@
 
 buildOctavePackage rec {
   pname = "audio";
-  version = "2.0.12";
+  version = "2.0.13";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-audio";
     tag = "release-${version}";
-    hash = "sha256-DO7tNnYIJME08u8Kxbgkq8D4ZT0dvxiqK2deJEWmCyU=";
+    hash = "sha256-S/CFXhoCFWx2MaHC82ypoZhjlDp7OwUV5H7MtGy2WfY=";
   };
 
   nativeBuildInputs = [
