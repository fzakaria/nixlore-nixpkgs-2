From: "Netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: 1.2.8 -> 1.2.9
Date: Mon, 29 Aug 2022 21:34:48 +0000
Message-ID: <188864.patch.64e9c7049974@nixpkgs.nixlore.dev>
In-Reply-To: <188864@nixpkgs.nixlore.dev>
References: <188864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188864/commits/64e9c7049974389dd8c835dd02f3aa1ac8894822
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/btop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index 4dc469846cc8..8c2c248fc97e 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -8,8 +8,8 @@
 
 stdenv.mkDerivation rec {
   pname = "btop";
-  version = "1.2.8";
-  hash = "sha256-X+JJXv+8EIh0hjYnKkeQ3+XQ6CerHrEvPCok5DYxcwc=";
+  version = "1.2.9";
+  hash = "sha256-YCVRWmBZmzAAFxMIWMBb8NPCRp8NeBtMqEbkgXYS9M4=";
 
   src = fetchFromGitHub {
     owner = "aristocratos";
