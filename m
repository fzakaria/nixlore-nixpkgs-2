From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: 1.26.6 -> 1.26.8
Date: Wed, 21 Apr 2021 11:40:25 +0000
Message-ID: <120047.patch.2cc7cd70de6e@nixpkgs.nixlore.dev>
In-Reply-To: <120047@nixpkgs.nixlore.dev>
References: <120047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120047/commits/2cc7cd70de6eccf8ba0e7e0521903ff3b8310ddc
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 59ac28f28b06..d99a269d8719 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -10,11 +10,11 @@ let
   pythonForDocs = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
 in stdenv.mkDerivation rec {
   pname = "network-manager";
-  version = "1.26.6";
+  version = "1.26.8";
 
   src = fetchurl {
     url = "mirror://gnome/sources/NetworkManager/${stdenv.lib.versions.majorMinor version}/NetworkManager-${version}.tar.xz";
-    sha256 = "00wn7rjr588ipd2nc2v8d48a4rna0qlbrzkkfi5kskz7is6x4dqn";
+    sha256 = "sha256-5dIJoHK0er4en8x5Cjfdid4aKmVpm8YVZd0J8Xs+m9E=";
   };
 
   outputs = [ "out" "dev" "devdoc" "man" "doc" ];
