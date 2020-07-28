From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-gstreamer: no 'v' in version
Date: Tue, 28 Jul 2020 10:23:50 +0000
Message-ID: <94067.patch.66375a8bbc43@nixpkgs.nixlore.dev>
In-Reply-To: <94067@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067/commits/66375a8bbc43af072ca318f18492285c84637273
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/obs-gstreamer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
index 4cbab5099001..57b9b14336ac 100644
--- a/pkgs/applications/video/obs-studio/obs-gstreamer.nix
+++ b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-gstreamer";
-  version = "v0.1.0";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = "obs-gstreamer";
-    rev = version;
+    rev = "v${version}";
     sha256 = "1szfx5p2lb953blzw7prfd0nngjlwv2wn7jmnwvlssc9ci6jl6s8";
   };
 
