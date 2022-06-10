From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/58] flwrap: stdenv -> gcc10Stdenv
Date: Fri, 10 Jun 2022 02:27:49 +0000
Message-ID: <177119.patch.8372726fc47b@nixpkgs.nixlore.dev>
In-Reply-To: <177119@nixpkgs.nixlore.dev>
References: <177119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177119/commits/8372726fc47bb05e6aafea12fada0c79b74c91e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77aab56ca46e69328d0c261398ade4f344fb5af4)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b60c79c549bf..e1ec60e8b1e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26172,7 +26172,7 @@ with pkgs;
 
   fluxus = callPackage ../applications/graphics/fluxus { stdenv = gcc10StdenvCompat; };
 
-  flwrap = callPackage ../applications/radio/flwrap { };
+  flwrap = callPackage ../applications/radio/flwrap { stdenv = gcc10StdenvCompat; };
 
   fluidsynth = callPackage ../applications/audio/fluidsynth {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio CoreMIDI CoreServices;
