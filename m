From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] bob: update rev to match github
Date: Mon, 05 Sep 2022 09:55:02 +0000
Message-ID: <189832.patch.2ac0062d0d5b@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/2ac0062d0d5b513b975b76b27c01d11ccce78f6b
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bob/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index 40434df5401e..b43c71217c22 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -7,7 +7,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "benchkram";
     repo = pname;
-    rev = "v${version}";
+    rev = "${version}";
     sha256 = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
   };
 
