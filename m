From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcm: 1.4.0 -> 1.5.0
Date: Sun, 23 Apr 2023 02:54:02 +0000
Message-ID: <227730.patch.1ef54d4a89e3@nixpkgs.nixlore.dev>
In-Reply-To: <227730@nixpkgs.nixlore.dev>
References: <227730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227730/commits/1ef54d4a89e3adbf22e73dcf55f677a0483662a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lcm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/lcm/default.nix b/pkgs/development/libraries/lcm/default.nix
index 64d22f4c7dcd..dcd50a6f4fe1 100644
--- a/pkgs/development/libraries/lcm/default.nix
+++ b/pkgs/development/libraries/lcm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lcm";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "lcm-proj";
     repo = "lcm";
     rev = "v${version}";
-    hash = "sha256-ujz52m7JuE5DYGM9QHLwVWVVBcny4w05J6Eu6DI2HBI=";
+    hash = "sha256-IFHoJl5OtnUb+w3gLG5f578yAektjgrY9Uj2eUVoIrc=";
   };
 
   outputs = [ "out" "dev" "man" ];
