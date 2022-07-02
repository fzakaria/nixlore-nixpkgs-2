From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] chore: remove unused
Date: Sat, 02 Jul 2022 17:47:12 +0000
Message-ID: <179932.patch.238a0ca339a3@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/238a0ca339a39b76c861821c1877c694bc949f94
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/nixpacks/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
index a51b12fd0d50..fa2994e88983 100644
--- a/pkgs/applications/virtualization/nixpacks/default.nix
+++ b/pkgs/applications/virtualization/nixpacks/default.nix
@@ -3,9 +3,7 @@
 rustPlatform.buildRustPackage rec {
   pname = "nixpacks";
   version = "v0.1.7";
-  doCheck = true;
   cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
-  nativeBuildInputs = [ clippy ];
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = pname;
