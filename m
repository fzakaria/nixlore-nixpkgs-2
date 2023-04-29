From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygltf: 2.8.7 -> 2.8.13
Date: Sat, 29 Apr 2023 15:29:08 +0000
Message-ID: <228937.patch.690f20bf8a65@nixpkgs.nixlore.dev>
In-Reply-To: <228937@nixpkgs.nixlore.dev>
References: <228937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228937/commits/690f20bf8a65143487b33375d5098ba606d64e80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tinygltf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tinygltf/default.nix b/pkgs/development/libraries/tinygltf/default.nix
index 4f965c653850..20fef5491035 100644
--- a/pkgs/development/libraries/tinygltf/default.nix
+++ b/pkgs/development/libraries/tinygltf/default.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.8.7";
+  version = "2.8.13";
   pname = "tinygltf";
 
   src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
     rev = "v${version}";
-    hash = "sha256-uQlv+mUWnqUJIXnPf2pVuRg1akcXAfqyBIzPPmm4Np4=";
+    hash = "sha256-eyCa52wlV4RLATp4RE3+5hLSdSNWxLgz7MjdgMqsais=";
   };
 
   nativeBuildInputs = [ cmake ];
