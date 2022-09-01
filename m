From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ogg: set minimalOCamlVersion to 4.08
Date: Thu, 01 Sep 2022 23:12:00 +0000
Message-ID: <189373.patch.721bbcd50e6d@nixpkgs.nixlore.dev>
In-Reply-To: <189373@nixpkgs.nixlore.dev>
References: <189373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189373/commits/721bbcd50e6df4811ae3a9594da69280498ce82f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ogg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ogg/default.nix b/pkgs/development/ocaml-modules/ogg/default.nix
index c9faf8c050a1..c450d6ad1522 100644
--- a/pkgs/development/ocaml-modules/ogg/default.nix
+++ b/pkgs/development/ocaml-modules/ogg/default.nix
@@ -4,8 +4,6 @@ buildDunePackage rec {
   pname = "ogg";
   version = "0.7.3";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ogg";
@@ -13,6 +11,8 @@ buildDunePackage rec {
     sha256 = "sha256-D6tLKBSGfWBoMfQrWmamd8jo2AOphJV9xeSm+l06L5c=";
   };
 
+  minimalOCamlVersion = "4.08";
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libogg ];
 
