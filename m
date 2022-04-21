From: "Christian Luetke Stetzkamp" <clkamp@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: unstable-2022-01-25 -> unstable-2022-03-19
Date: Thu, 21 Apr 2022 10:46:07 +0000
Message-ID: <169571.patch.884d77a9db61@nixpkgs.nixlore.dev>
In-Reply-To: <169571@nixpkgs.nixlore.dev>
References: <169571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169571/commits/884d77a9db617fd61f8f244cef24ea90756519c8
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
index d2d4927c1135..0386bf933c00 100644
--- a/pkgs/applications/audio/psst/default.nix
+++ b/pkgs/applications/audio/psst/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "psst";
-  version = "unstable-2022-01-25";
+  version = "unstable-2022-03-19";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
     repo = pname;
-    rev = "1627cd4a301dd51e9ee3034294cd7b0d94d02ddc";
-    sha256 = "sha256-kepvYhmieXx6Hj79aqaA7tYUnueaBsNx0U4lV7K6LuU=";
+    rev = "2d2cf6511da401b7e8e6e3c16b9386b9fb8f6c92";
+    sha256 = "sha256-E0cgs1e67bky8VMxUcKDCoMba48fVkCqDDo4MhEwpBA=";
   };
 
-  cargoSha256 = "sha256-DcdlQudGyWUUAacV7pAOLDvhd1fgAkEesdxDkHSYm4M=";
+  cargoSha256 = "sha256-nMeBRS/0JfHoo96AVcusO4CJlDSqGkWlYif8+gXG7AE=";
   # specify the subdirectory of the binary crate to build from the workspace
   buildAndTestSubdir = "psst-gui";
 
