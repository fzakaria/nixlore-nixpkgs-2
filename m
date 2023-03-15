From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: 1.1.0-alpha.10 -> 1.1.0-alpha.11
Date: Wed, 15 Mar 2023 14:49:43 +0000
Message-ID: <221332.patch.4d0e7f46f21a@nixpkgs.nixlore.dev>
In-Reply-To: <221332@nixpkgs.nixlore.dev>
References: <221332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221332/commits/4d0e7f46f21a164cd60e66ee0c282de50c9fc3cd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
index 8941a5c7c6cd..d5c1e83ab822 100644
--- a/pkgs/servers/kanidm/default.nix
+++ b/pkgs/servers/kanidm/default.nix
@@ -17,16 +17,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "kanidm";
-  version = "1.1.0-alpha.10";
+  version = "1.1.0-alpha.11";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "fb76326234bffd9c9f3f24808d113f2c335c86fe";
-    hash = "sha256-nE3zyigorAbDp5mgXzoyXWGOG+GaFC//SS/7Z9zj1Ps=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-TVGLL1Ir/Nld0kdhWmcYYmChrW42ctJPY/U7wtuEwCo=";
   };
 
-  cargoSha256 = "sha256-/CcmKYPtBHNdhJnO0OmZtW/39HH58qmCE9hFbIiNsaE=";
+  cargoSha256 = "sha256-xYnZlPpnNPzk4IWuEcPQHudYR9IVsr4/JMHV7H1HAXw=";
 
   KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
 
