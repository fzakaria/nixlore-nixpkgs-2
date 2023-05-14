From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 7.0.2 -> 7.0.3
Date: Sun, 14 May 2023 07:18:50 +0000
Message-ID: <231799.patch.97f75d265b0f@nixpkgs.nixlore.dev>
In-Reply-To: <231799@nixpkgs.nixlore.dev>
References: <231799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231799/commits/97f75d265b0faa56fdbc2b5a99955975c7c6241a
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/versions.nix    | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 2c8161188819..24d596ef407d 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version =			"7.0.2";
+      version =			"7.0.3";
       src = {
-        rev =			"6a45011f421d65a241e1df4a2dc720819922f343";
-        sha256 =		"0san7pjgvd8niwrki722qb6y46r71rlyspqp43pmkiz55dmz52zx";
+        rev =			"9976a95d7ed5e2244c7bfce17afb078c91488121";
+        sha256 =		"1sfpr5fkibsxy9xxrfhw2x9gf4f0sjqybc0yff6k5bjn767asl41";
       };
     };
     libVersion = {
-      version =			"7.0.2";
+      version =			"7.0.3";
       libSources = {
-        symbols.rev =		"22ed11504c140fded542eeb104cdb02e0a65672e";
-        symbols.sha256 =	"0aah92rb8yx00z0xwx9z7xn5rrw4cc3z35gr7c0bnb49hiak01jc";
-        templates.rev =		"331068741c80fee8195646d3dee40f3b840495e7";
+        symbols.rev =		"ceb4d7bdb7a15722c13ac355b8f5c8ca8698a797";
+        symbols.sha256 =	"1bpgs56fymz31kz3xkndkbi3fgdggp0yavdmb4a1ilwy6hbhxnqd";
+        templates.rev =		"41db416ca471aa7e4c3760fc7ffe824d793a7116";
         templates.sha256 =	"1qi20mrsfn4fxmr1fyphmil2i9p2nzmwk5rlfchc5aq2194nj3lq";
-        footprints.rev =	"e187e2dfa9bd04d91cad0d875049ab56780b6e32";
-        footprints.sha256 =	"1qrdznfd4a6kzwd4aaijkpyjy0xnrmi66isq9z52652a8s6ja48v";
-        packages3d.rev =	"6374ae3db8b43a4d779185b7017fcfe0e1f32590";
-        packages3d.sha256 =	"1nkk4325jh89vh52ykfnf9pz1k3jk5017gz6r2cia2v4b3jadi31";
+        footprints.rev =	"828e206c5a0c6c351e10d82f6b7f67173cad45e6";
+        footprints.sha256 =	"0h35j0gyylaflf9nd5zd531dfl13c5qvi0w7176bwnj7klxr8gj4";
+        packages3d.rev =	"66e0354636eff67cf452b0eabdd80c7573fe7910";
+        packages3d.sha256 =	"1bzb6b7llzwabjkdd0xsyan0x8kihccap4gwvipzydfg7gm5fjxm";
       };
     };
   };
