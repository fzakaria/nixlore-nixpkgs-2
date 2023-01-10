From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: 2.8.2 -> 2.12.3
Date: Tue, 10 Jan 2023 12:05:23 +0000
Message-ID: <209260.c1377160296@nixpkgs.nixlore.dev>
In-Reply-To: <209260@nixpkgs.nixlore.dev>
References: <209260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209260#issuecomment-1377160296
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a patch for the newest version
```patch
diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
index 86d3206..fff6a66 100644
--- a/pkgs/os-specific/darwin/sketchybar/default.nix
+++ b/pkgs/os-specific/darwin/sketchybar/default.nix
@@ -10,13 +10,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sketchybar";
-  version = "2.12.3";
+  version = "2.13.2";
 
   src = fetchFromGitHub {
     owner = "FelixKratz";
     repo = "SketchyBar";
     rev = "v${version}";
-    sha256 = "sha256-ZTEJvwJVUq1tQY/bFU209oMIykKI4Q0A8ozrq3JBdEY=";
+    sha256 = "sha256-EPpD1QuJXFFwWcs1gmhjf9zm6mkEM72Zr8NOAAgxI4I=";
   };
 
   buildInputs = [ Carbon Cocoa DisplayServices SkyLight ]


```
