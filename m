From: "sbstrd" <sebastian.soroori@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updates Bitwig Studio 3 to its latest version
Date: Wed, 09 Dec 2020 15:50:38 +0000
Message-ID: <106460.patch.8867722ea560@nixpkgs.nixlore.dev>
In-Reply-To: <106460@nixpkgs.nixlore.dev>
References: <106460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106460/commits/8867722ea560499737083409a786eb6b6d3e03cb
X-GitHub-Login: sorooris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.2.8 -> 3.3
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 6841cd6e75d9..ce2e9c49d4c7 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -2,11 +2,11 @@
 
 bitwig-studio1.overrideAttrs (oldAttrs: rec {
   name = "bitwig-studio-${version}";
-  version = "3.2.8";
+  version = "3.3";
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
-    sha256 = "18ldgmnv7bigb4mch888kjpf4abalpiwmlhwd7rjb9qf6p72fhpj";
+    sha256 = "014xv8xisx940a7nh4r7chpp58snvyams499xk62iayqqy1zgalv";
   };
 
   buildInputs = oldAttrs.buildInputs ++ [ xorg.libXtst ];
