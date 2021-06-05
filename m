From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dolphinEmuMaster: 5.0-14002 -> 5.0-14345
Date: Sat, 05 Jun 2021 21:48:38 +0000
Message-ID: <125855.patch.e06f0e4489da@nixpkgs.nixlore.dev>
In-Reply-To: <125855@nixpkgs.nixlore.dev>
References: <125855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125855/commits/e06f0e4489da07440bac3098487a34c4ed499a92
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 116279145603..29c02d80ba02 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -21,13 +21,13 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "dolphin-emu";
-  version = "5.0-14002";
+  version = "5.0-14345";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "53222560650e4a99eceafcd537d4e04d1c50b3a6";
-    sha256 = "1m71gk9hm011fpv5hmpladf7abkylmawgr60d0czkr276pzg04ky";
+    rev = "2f8c9a77356b8eac8fdff0e9312fe2a8896c92b5";
+    sha256 = "0aw67drwsbswqcg18y1rx3di3hcq03pn7idk8s0mfi7sa8wja9i4";
   };
 
   nativeBuildInputs = [ cmake pkg-config ]
