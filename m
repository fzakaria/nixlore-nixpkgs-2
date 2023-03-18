From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mafft: 7.508 -> 7.515
Date: Sat, 18 Mar 2023 15:49:03 +0000
Message-ID: <221864.patch.f3b75ef3ce58@nixpkgs.nixlore.dev>
In-Reply-To: <221864@nixpkgs.nixlore.dev>
References: <221864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221864/commits/f3b75ef3ce58f8b91a53848f590a37f89bb54148
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mafft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/mafft/default.nix b/pkgs/applications/science/biology/mafft/default.nix
index 19d0d93c58df..6b317b43de6e 100644
--- a/pkgs/applications/science/biology/mafft/default.nix
+++ b/pkgs/applications/science/biology/mafft/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mafft";
-  version = "7.508";
+  version = "7.515";
 
   src = fetchFromGitLab {
     owner = "sysimm";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-XQllmTgLntCBUFJzV2HL4f4oMilcUVTRgcfeZBdD5c0=";
+    rev = "v${version}";
+    sha256 = "sha256-ssZvjOHJLsBjB48sKr1U7VrRZUIduFkme22MdVbzoNk=";
   };
 
   preBuild = ''
