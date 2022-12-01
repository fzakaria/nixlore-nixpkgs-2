From: "luxus" <luxuspur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sketchybar:2.7.1 -> 2.11.2
Date: Thu, 01 Dec 2022 09:48:31 +0000
Message-ID: <203897.patch.2366a153aa69@nixpkgs.nixlore.dev>
In-Reply-To: <203897@nixpkgs.nixlore.dev>
References: <203897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203897/commits/2366a153aa693cdae60baef4d8b0140a4e3fbe67
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/sketchybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
index 4f089c7be3e1..0ff478ad60f1 100644
--- a/pkgs/os-specific/darwin/sketchybar/default.nix
+++ b/pkgs/os-specific/darwin/sketchybar/default.nix
@@ -10,13 +10,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sketchybar";
-  version = "2.8.2";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "FelixKratz";
     repo = "SketchyBar";
     rev = "v${version}";
-    sha256 = "sha256-GmM+0h6xxUzW2kpTDZWAiqJAXoQgdsJRlNbvsuxKmZ8=";
+    sha256 = "sha256-vVOO4rAEp8/h6lkqDwn44GZYIEBrkqsuoDSz3aZs+pQ=";
   };
 
   buildInputs = [ Carbon Cocoa SkyLight ]
