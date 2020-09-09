From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noisetorch: 0.8.0-beta -> 0.8.2
Date: Wed, 09 Sep 2020 11:31:57 +0000
Message-ID: <97530.patch.eb065adbdefa@nixpkgs.nixlore.dev>
In-Reply-To: <97530@nixpkgs.nixlore.dev>
References: <97530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97530/commits/eb065adbdefa5446af7ea08d912caff8254995b0
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/noisetorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
index 15335c15d2af..1932f239cfd7 100644
--- a/pkgs/applications/audio/noisetorch/default.nix
+++ b/pkgs/applications/audio/noisetorch/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "NoiseTorch";
-  version = "0.8.0-beta";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "lawl";
     repo = "NoiseTorch";
     rev = version;
-    sha256 = "0cb9vbszxrgq83q5p5y5vgs2fvywlwmjglcamhibscag2zdd8kdp";
+    sha256 = "14i04rmraxbddcvk0k9c6ak9invln7002g5jms54kcjzv9p39hbf";
   };
 
   patches = [ ./version.patch ./embedlibrnnoise.patch ];
