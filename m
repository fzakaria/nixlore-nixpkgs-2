From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] raspberrypifw: 1.20210805 -> 1.20211029
Date: Thu, 04 Nov 2021 19:40:05 +0000
Message-ID: <144649.patch.85ce96782f2c@nixpkgs.nixlore.dev>
In-Reply-To: <144649@nixpkgs.nixlore.dev>
References: <144649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144649/commits/85ce96782f2c02af33c365825b469cb043e28d19
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 29c1859121e0..85d308917b17 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -3,13 +3,13 @@
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
   pname = "raspberrypi-firmware";
-  version = "1.20210805";
+  version = "1.20211029";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "firmware";
     rev = version;
-    sha256 = "1nndhjv4il42yw3pq8ni3r4nlp1m0r229fadrf4f9v51mgcg11i1";
+    sha256 = "J527tS1ky36TSPn6isBGWqZBDXGyuqvWV9hxP1aJlL8=";
   };
 
   installPhase = ''
