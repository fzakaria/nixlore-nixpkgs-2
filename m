From: "JasonCG" <jasoncg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/wofi-emoji/default.nix
Date: Tue, 05 Sep 2023 15:54:35 +0000
Message-ID: <253449.patch.b9ad65da366e@nixpkgs.nixlore.dev>
In-Reply-To: <253449@nixpkgs.nixlore.dev>
References: <253449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253449/commits/b9ad65da366e28dcfc74766479792e21d3222a7d
X-GitHub-Login: jasoncg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/misc/wofi-emoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index c7d972b8f9b88..f759ee34fb0f4 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "Zeioth";
     repo = pname;
     rev = "796d688b71ac9fa1e5b2c1b9a3fa11dba801b02b";
-    sha256="sha256-HBsqekNuKqxaKaSeLboukLm4Lkg9JakPO7uN3Z8QBC8=";
+    hash = "sha256-HBsqekNuKqxaKaSeLboukLm4Lkg9JakPO7uN3Z8QBC8=";
   };
 
   nativeBuildInputs = [ jq ];
