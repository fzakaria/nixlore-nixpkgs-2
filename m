From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] LASzip2: Use `nativeBuildInputs` for `cmake`
Date: Thu, 25 Jun 2020 22:20:35 +0000
Message-ID: <91523.patch.8f753cb7fb8a@nixpkgs.nixlore.dev>
In-Reply-To: <91523@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523/commits/8f753cb7fb8a6b77df1d5702f06690036f080144
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/LASzip/LASzip2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/LASzip/LASzip2.nix b/pkgs/development/libraries/LASzip/LASzip2.nix
index 418900ddeeb5..e49909917c2a 100644
--- a/pkgs/development/libraries/LASzip/LASzip2.nix
+++ b/pkgs/development/libraries/LASzip/LASzip2.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "b8e8cc295f764b9d402bc587f3aac67c83ed8b39f1cb686b07c168579c61fbb2";
   };
 
-  buildInputs = [cmake];
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Turn quickly bulky LAS files into compact LAZ files without information loss";
