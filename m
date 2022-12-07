From: "laairoy" <laairoy@yahoo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vivaldi: 5.4.2753.47 -> 5.6.2867.36
Date: Wed, 07 Dec 2022 17:26:57 +0000
Message-ID: <205022.patch.94031a44388a@nixpkgs.nixlore.dev>
In-Reply-To: <205022@nixpkgs.nixlore.dev>
References: <205022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205022/commits/94031a44388abd66b0327db47a31db47bc11358c
X-GitHub-Login: laairoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 53c01b977e4e..5492205b5526 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -20,11 +20,12 @@ let
   vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
 in stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "5.4.2753.47";
+  version = "5.6.2867.36";
+
 
   src = fetchurl {
     url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}-1_amd64.deb";
-    sha256 = "1p155mcrmfz395yajxa6fqjk1paac216kim26i3r56wah5329gmr";
+    sha256 = "1bnxdylr3bh7q1j1559lmh0rigaxh6rcmsjwc63myvpz36jyjdbm";
   };
 
   unpackPhase = ''
