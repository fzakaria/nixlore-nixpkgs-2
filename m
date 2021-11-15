From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.pygame-gui: 0.5.7 -> 057
Date: Mon, 15 Nov 2021 03:35:10 +0000
Message-ID: <146067.patch.ae0a99014586@nixpkgs.nixlore.dev>
In-Reply-To: <146067@nixpkgs.nixlore.dev>
References: <146067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146067/commits/ae0a99014586dbe7ccf734a9a44b5cee0efd8028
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
