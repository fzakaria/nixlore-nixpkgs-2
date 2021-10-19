From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] picom-tryone: fixed sha256
Date: Tue, 19 Oct 2021 05:14:13 +0000
Message-ID: <142171.patch.65e7e24fec53@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/65e7e24fec53bb97b29b6fed92db091a5d0a9954
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last digit was wrong (I altered it manually in testing). Adjusted it to the correct sha256
---
 pkgs/applications/window-managers/picom-tryone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
index 12fda757e3b9..3bbb942522ac 100644
--- a/pkgs/applications/window-managers/picom-tryone/default.nix
+++ b/pkgs/applications/window-managers/picom-tryone/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "tryone144";
     repo = "picom";
     rev = "5e0215abab83f11628703bfd279d618bca4ce5ef";
-    sha256 = "1ajv396p5421clwzm3am08gcp9nqqrwp2v92g6n0vwxqnx7c2di3";
+    sha256 = "1ajv396p5421clwzm3am08gcp9nqqrwp2v92g6n0vwxqnx7c2di8";
     fetchSubmodules = true;
   };
 
