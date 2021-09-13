From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.pygame-gui: 0.5.7 -> 057
Date: Mon, 13 Sep 2021 16:25:58 +0000
Message-ID: <137667.patch.06a1e872062a@nixpkgs.nixlore.dev>
In-Reply-To: <137667@nixpkgs.nixlore.dev>
References: <137667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137667/commits/06a1e872062a84e31aa464436e8ad7f47215969f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-gui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
index 58f65b6d0f41..84bdbbef1a58 100644
--- a/pkgs/development/python-modules/pygame-gui/default.nix
+++ b/pkgs/development/python-modules/pygame-gui/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pygame-gui";
-  version = "0.5.7";
+  version = "057";
 
   src = fetchFromGitHub {
     owner = "MyreMylar";
     repo = "pygame_gui";
-    rev = "v_${lib.replaceStrings ["."] [""] version}";
-    sha256 = "4P2PT8/7oA5Q7H4+pm7BOET7w05pQYQltXVV3+YVrVE=";
+    rev = "v_${version}";
+    sha256 = "0ldd2pkdymbmnljq8hb99v1zni1qq5pacgkyxi80x87vrx7qzzg0";
   };
 
   propagatedBuildInputs = [ pygame ];
