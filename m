From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/sunvox/default.nix
Date: Sun, 06 Mar 2022 13:06:29 +0000
Message-ID: <163000.patch.d12c8f1382aa@nixpkgs.nixlore.dev>
In-Reply-To: <163000@nixpkgs.nixlore.dev>
References: <163000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163000/commits/d12c8f1382aa74deedccd7b5187154482c77c006
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sunvox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
index a18d5ca0f3ac..503079b9ed4b 100644
--- a/pkgs/applications/audio/sunvox/default.nix
+++ b/pkgs/applications/audio/sunvox/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "2.0e";
 
   src = fetchurl {
-    url = "http://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
+    url = "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
     sha256 = "sha256-v4dQnRr7pusOAHX8ytDChKixYxEIjg30vOTD6uA/S0o=";
   };
 
