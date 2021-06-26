From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] Update pkgs/applications/networking/aws-client-vpn/default.nix
Date: Sat, 26 Jun 2021 23:33:58 +0000
Message-ID: <128262.patch.0eb95f7cecf0@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/0eb95f7cecf086ccd75d750c0e56c6f05775fe5a
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/aws-client-vpn/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 4e6bc24dce46..56c50107bb98 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -28,9 +28,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out
-    cp -av etc opt/awsvpnclient usr/share $out
     mkdir -p $out/bin
+    cp -av etc opt/awsvpnclient usr/share $out
     ln -s "$out/awsvpnclient/AWS VPN Client" "$out/bin/AWS VPN Client"
     ln -s "$out/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"
   '';
