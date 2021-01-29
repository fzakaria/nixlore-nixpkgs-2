From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geonkick: 2.6.1 -> 2.7.0
Date: Fri, 29 Jan 2021 17:45:44 +0000
Message-ID: <111184.patch.f91c9b90fbd6@nixpkgs.nixlore.dev>
In-Reply-To: <111184@nixpkgs.nixlore.dev>
References: <111184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111184/commits/f91c9b90fbd63795f062125e13843b21727c7c08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/geonkick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/geonkick/default.nix b/pkgs/applications/audio/geonkick/default.nix
index 6812cb4ef0fb..06f22c2e152a 100644
--- a/pkgs/applications/audio/geonkick/default.nix
+++ b/pkgs/applications/audio/geonkick/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "geonkick";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchFromGitLab {
     owner = "iurie-sw";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1l647j11pb9lkknnh4q99mmfcvr644b02lfcdjh98z60vqm1s54c";
+    sha256 = "sha256-MSTEMhY7Amk3n6dkVk/fnMTIp1dbB0RZo7xhQyreNXA=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
