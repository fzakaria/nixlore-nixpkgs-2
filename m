From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Apply suggestions from code review
Date: Mon, 18 Jul 2022 15:17:40 +0000
Message-ID: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963/commits/f3e0e5b9930e1fbca817b3738d7a7b8dcab62fec
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/blesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
index 3aa0bb5ac831..f342f408540f 100644
--- a/pkgs/shells/bash/blesh/default.nix
+++ b/pkgs/shells/bash/blesh/default.nix
@@ -8,8 +8,8 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  name = "ble.sh";
-  version = "2022-07-24";
+  name = "blesh";
+  version = "unstable-2022-07-24";
 
   src = fetchFromGitHub {
     owner = "akinomyoga";
