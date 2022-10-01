From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] kns: change version to reference a specific commit as this repo does not have releases
Date: Sat, 01 Oct 2022 22:48:08 +0000
Message-ID: <193995.patch.272b7cfca714@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/272b7cfca714f28b636f19f03ab438a1260c5604
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kns/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 82171498246f..6bfafdb69711 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -7,12 +7,11 @@ stdenvNoCC.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "blendle";
     repo = pname;
-    rev = version;
-    sha256 = "1y7m6ln3xricmrwf8638hqbmnbipfag1c1c04apfd4vcj7sqzm6b";
+    rev = "adddff3690d6bde62844e68e0edf304023927a9b";
+    sha256 = "sha256-zcJaH+Uyc/rCDRlQi+lSKaG7z4VWlNZ13klDnvL3Jgc=";
   };
 
   strictDeps = true;
-  buildInputs = [ bash ];
 
   installPhase = ''
     runHook preInstall
