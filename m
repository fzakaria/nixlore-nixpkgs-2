From: "Ryan Trinkle" <ryan@trinkle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.image: 2.12.0 -> 2.14.0
Date: Tue, 15 Nov 2022 13:13:57 +0000
Message-ID: <201316.patch.9301018d9094@nixpkgs.nixlore.dev>
In-Reply-To: <201316@nixpkgs.nixlore.dev>
References: <201316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201316/commits/9301018d90943b049e3bc592a20709a2ae544ca5
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
index 8bff55fadc64..78fcedfbd360 100644
--- a/pkgs/development/octave-modules/image/default.nix
+++ b/pkgs/development/octave-modules/image/default.nix
@@ -5,11 +5,11 @@
 
 buildOctavePackage rec {
   pname = "image";
-  version = "2.12.0";
+  version = "2.14.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1d3kqhbkq9acc29k42fcilfmykk9a0r321mvk46l5iibc7nqrmg7";
+    sha256 = "sha256-dRXqIRqMuO9dnTurhaNunfVHXosFqRmgeODVJ0YHcTM=";
   };
 
   meta = with lib; {
