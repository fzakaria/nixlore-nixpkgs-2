From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/wofi-emoji/default.nix
Date: Thu, 15 Jul 2021 10:06:53 +0000
Message-ID: <130260.patch.dec3698feb40@nixpkgs.nixlore.dev>
In-Reply-To: <130260@nixpkgs.nixlore.dev>
References: <130260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130260/commits/dec3698feb405aeaf263a8fcb76f57fc3ae8b5f9
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wofi-emoji/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index 317f5968f821..201add9cda25 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -7,9 +7,6 @@ let
     sha256 = "sha256-Tn0vba129LPlX+MRcCBA9qp2MU1ek1jYzVCqoNxCL/w=";
     rev = "v4.0.0.rc2";
   };
-  meta = with lib; {
-   license = licenses.mit;
-  };
 
 in stdenv.mkDerivation rec {
   pname = "wofi-emoji";
