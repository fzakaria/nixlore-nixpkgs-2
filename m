From: "Ronuk Raval" <ronuk.raval@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-nomad: 0.6.0 -> 0.7.0
Date: Sat, 23 Sep 2023 05:12:03 +0000
Message-ID: <256820.patch.1d8a157145c8@nixpkgs.nixlore.dev>
In-Reply-To: <256820@nixpkgs.nixlore.dev>
References: <256820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256820/commits/1d8a157145c8e5a532f06006489da1713e435e6a
X-GitHub-Login: rraval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/rraval/git-nomad/releases/tag/v0.7.0
---
 pkgs/applications/version-management/git-nomad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-nomad/default.nix b/pkgs/applications/version-management/git-nomad/default.nix
index 15534fc01bb3..8c6a90f897d9 100644
--- a/pkgs/applications/version-management/git-nomad/default.nix
+++ b/pkgs/applications/version-management/git-nomad/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "git-nomad";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "rraval";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-1PXAdXafkPOIVzaWjW/RlWHwYhMqPoj0Hj5JmOMUj8A=";
+    hash = "sha256-KrxP2P62Dfx1ZBeYAuhUYdSxNG18I7PJTvbXBS93k2k=";
   };
 
-  cargoHash = "sha256-ULcdJRla1JwI0y6ngW9xQXjNw2wO48HuAczsNIsJJK0=";
+  cargoHash = "sha256-eu/TAAJ8nsZkLgDKO4bVeNNjhTsz4lugHqhaSKrwyMc=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.SystemConfiguration
