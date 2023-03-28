From: "sotommi" <tomas.sopko@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removing blank spaces in default.nix
Date: Tue, 28 Mar 2023 21:20:23 +0000
Message-ID: <223633.patch.855ef172221a@nixpkgs.nixlore.dev>
In-Reply-To: <223633@nixpkgs.nixlore.dev>
References: <223633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223633/commits/855ef172221add88741d9789171044100d5df36d
X-GitHub-Login: sotommi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/curo-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/medicine/curo-ui/default.nix b/pkgs/applications/science/medicine/curo-ui/default.nix
index 406ab50c0dbd..c678eb3d8af5 100644
--- a/pkgs/applications/science/medicine/curo-ui/default.nix
+++ b/pkgs/applications/science/medicine/curo-ui/default.nix
@@ -13,10 +13,10 @@ let
     inherit pname version src;
   };
 
-in 
+in
 appimageTools.wrapType2 {
   inherit pname version src;
-  
+
   extraInstallCommands = ''
     mv $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/curo.desktop $out/share/applications/curo.desktop
