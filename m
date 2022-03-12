From: "SaltyKitkat" <954537646@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] logseq: update to 0.6.3
Date: Sat, 12 Mar 2022 05:16:57 +0000
Message-ID: <163754.patch.bf425cd235cb@nixpkgs.nixlore.dev>
In-Reply-To: <163754@nixpkgs.nixlore.dev>
References: <163754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163754/commits/bf425cd235cb4d71b9675bca5ddbd7d8aef43b9c
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 7d320f28b684..81c9e9d55156 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "logseq";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchurl {
     url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
-    sha256 = "TJDzHdGi2BSPVzMqkZSK6ZMrxCVVPHDkdIJw3KLDTo8=";
+    sha256 = "o3tBHk7bauNczz6lPS3lV0mpYEaBa0lh/mAJKJM2eWU=";
     name = "${pname}-${version}.AppImage";
   };
 
