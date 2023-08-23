From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm: 3.1.12 -> 4.1.3
Date: Wed, 23 Aug 2023 12:08:00 +0000
Message-ID: <250969.patch.0d99b1e242fe@nixpkgs.nixlore.dev>
In-Reply-To: <250969@nixpkgs.nixlore.dev>
References: <250969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250969/commits/0d99b1e242fe7c4b6be3c6e802f739e0377976ad
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/projectm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
index 09db5ad83393f..f5f1a5d8d6dfc 100644
--- a/pkgs/applications/audio/projectm/default.nix
+++ b/pkgs/applications/audio/projectm/default.nix
@@ -12,15 +12,16 @@
   which,
 }:
 
+
 mkDerivation rec {
   pname = "projectm";
-  version = "3.1.12";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "projectM";
     rev = "v${version}";
-    sha256 = "sha256-oEfOx93JyR94II5NkUCvMwqxuV7ktpOHZ8PNMLCiqDw=";
+    sha256 = "sha256-CvKEeUIi/2RxO3uQMdKgOqtsbOR4cnuRwTpXJKV7P5k=";
   };
 
   nativeBuildInputs = [
