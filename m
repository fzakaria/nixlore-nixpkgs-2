From: "Creator54" <hi.creator54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/video/ani-cli/default.nix
Date: Sun, 03 Jul 2022 18:51:42 +0000
Message-ID: <180037.patch.732a50c31455@nixpkgs.nixlore.dev>
In-Reply-To: <180037@nixpkgs.nixlore.dev>
References: <180037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180037/commits/732a50c31455388daf07ad50b74e24cdfdec9460
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/ani-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 7d51307cddce..8f2ab7aeb6c5 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "pystardust";
     repo = "ani-cli";
     rev = "v${version}";
-    sha256 = "LSyqcJX+bPW/qtO3FaZh9RaXW2xeGc/9tdC2CmhDwUw=";
+    sha256 = "sha256-LSyqcJX+bPW/qtO3FaZh9RaXW2xeGc/9tdC2CmhDwUw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
