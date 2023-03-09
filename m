From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blesh: 2022-07-29 -> 0.3.3
Date: Thu, 09 Mar 2023 04:44:56 +0000
Message-ID: <220272.patch.adc33f3318d3@nixpkgs.nixlore.dev>
In-Reply-To: <220272@nixpkgs.nixlore.dev>
References: <220272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220272/commits/adc33f3318d3e8c94dff735b2fcb97aef37ab03e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/akinomyoga/ble.sh/releases/tag/v0.3.3
---
 pkgs/shells/bash/blesh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
index caadb94f4f1f..3b590bd54e07 100644
--- a/pkgs/shells/bash/blesh/default.nix
+++ b/pkgs/shells/bash/blesh/default.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "blesh";
-  version = "unstable-2022-07-29";
+  version = "0.3.3";
 
   src = fetchzip {
-    url = "https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly-20220729+a22e145.tar.xz";
-    sha256 = "088jv02y40pjcfzgrbx8n6aksznfh6zl0j5siwfw3pmwn3i16njw";
+    url = "https://github.com/akinomyoga/ble.sh/releases/download/v${version}/ble-${version}.tar.xz";
+    sha256 = "sha256-iKL6TmiFQT/CDUdyLocLo87reWW+ss0XEQrvprE24II=";
   };
 
   dontBuild = true;
