From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.paf: 0.1.0 -> 0.2.0
Date: Sun, 23 Oct 2022 19:35:00 +0000
Message-ID: <197422.patch.9b9c3dd0ee7e@nixpkgs.nixlore.dev>
In-Reply-To: <197422@nixpkgs.nixlore.dev>
References: <197422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197422/commits/9b9c3dd0ee7e7b2dc7ab325200a925da1ccd60d6
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/paf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/paf/default.nix b/pkgs/development/ocaml-modules/paf/default.nix
index cf7a25b81d0e..59f17d28d3bc 100644
--- a/pkgs/development/ocaml-modules/paf/default.nix
+++ b/pkgs/development/ocaml-modules/paf/default.nix
@@ -25,11 +25,11 @@
 
 buildDunePackage rec {
   pname = "paf";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/paf-le-chien/releases/download/${version}/paf-${version}.tbz";
-    sha256 = "sha256-JIJjECEbajauowbXot19vtiDhTpGAQiSCBY0AHZOyZM=";
+    sha256 = "sha256-TzhRxFTPkLMAsLPl0ONC8DRhJRGstF58+QRKbGuJZVE=";
   };
 
   minimalOCamlVersion = "4.08";
