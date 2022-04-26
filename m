From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Added sha256 for UE5 zip
Date: Tue, 26 Apr 2022 16:27:56 +0000
Message-ID: <170443.patch.76aea1d8b369@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/76aea1d8b369347c7c8d1ed8fea98b52c9cc90b1
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
index 3286ec172b65..db1375ed8fbf 100644
--- a/pkgs/games/ue5/default.nix
+++ b/pkgs/games/ue5/default.nix
@@ -39,8 +39,9 @@ in stdenv.mkDerivation rec {
 
   src = requireFile {
     name = "${sourceRoot}.zip";
-    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}";
-    sha256 = lib.fakeSha256;
+    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";
+    sha256 = "1v2rlq8fv95lk4g6r0a4yx47wz9y1ygas1pq71wf4df4y865nm09";
+    
   };
 
   buildInputs = [ dotnetPackages.Nuget ];
