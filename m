From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaylock-effects: changed source repository
Date: Sat, 09 Jul 2022 07:01:01 +0000
Message-ID: <180816.patch.2a6d0bdf94a9@nixpkgs.nixlore.dev>
In-Reply-To: <180816@nixpkgs.nixlore.dev>
References: <180816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180816/commits/2a6d0bdf94a97eec69bdcc0c58929eb3b1aa4075
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original repository seems not maintained anymore.
The new repo maintained by jirutka is up to date.
---
 pkgs/applications/window-managers/sway/lock-effects.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
index 6f1f337d23ee..80eea1218d26 100644
--- a/pkgs/applications/window-managers/sway/lock-effects.nix
+++ b/pkgs/applications/window-managers/sway/lock-effects.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "swaylock-effects";
-  version = "unstable-2021-10-21";
+  version = "1.6.10";
 
   src = fetchFromGitHub {
-    owner = "mortie";
+    owner = "jirutka";
     repo = "swaylock-effects";
-    rev = "a8fc557b86e70f2f7a30ca9ff9b3124f89e7f204";
-    sha256 = "sha256-GN+cxzC11Dk1nN9wVWIyv+rCrg4yaHnCePRYS1c4JTk=";
+    rev = "v${version}";
+    sha256 = "sha256-VkyH9XN/pR1UY/liG5ygDHp+ymdqCPeWHyU7/teJGbU=";
   };
 
   postPatch = ''
