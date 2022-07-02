From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] update: hashes
Date: Sat, 02 Jul 2022 17:47:08 +0000
Message-ID: <179932.patch.f86c463e0bee@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/f86c463e0bee03c5f03041a136abde9a7563fa0b
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/nixpacks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
index 5d1f93c77c94..372856926514 100644
--- a/pkgs/applications/virtualization/nixpacks/default.nix
+++ b/pkgs/applications/virtualization/nixpacks/default.nix
@@ -4,13 +4,13 @@ rustPlatform.buildRustPackage rec {
   pname = "nixpacks";
   version = "v0.1.7";
   doCheck = true;
-  cargoSha256 = "lEoCROgmRqcueQby4vR5GJOrQxCrjF3bBNeHsPmrAUk=";
+  cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
   nativeBuildInputs = [ clippy ];
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = pname;
     rev = version;
-    sha256 = "";
+    sha256 = "UxdK2e5VYcOEYdZn0oGRFIVGiwnPixiZ3rOnqJDSQO8=";
   };
   # skip `cargo test` due tests FHS dependency
   checkPhase = ''
