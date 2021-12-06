From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unshield: 1.5.0 -> 1.5.1
Date: Mon, 06 Dec 2021 06:07:13 +0000
Message-ID: <148886.patch.a785c5b5c8a5@nixpkgs.nixlore.dev>
In-Reply-To: <148886@nixpkgs.nixlore.dev>
References: <148886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148886/commits/a785c5b5c8a554268f55d70d3274542954b7981a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix library name and versioning broken in 1.5.0
---
 pkgs/tools/archivers/unshield/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/archivers/unshield/default.nix b/pkgs/tools/archivers/unshield/default.nix
index 22dbad332005..17d4e7854381 100644
--- a/pkgs/tools/archivers/unshield/default.nix
+++ b/pkgs/tools/archivers/unshield/default.nix
@@ -2,16 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "unshield";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "twogood";
     repo = "unshield";
     rev = version;
-    sha256 = "sha256-RUGcp6KagDSxeTTssz8tEYix75wFq60MV7Hoh9IPa0A=";
+    sha256 = "1p2inn93svm83kr5p0j1al0rx47f1zykmagxsblgy04gi942iza3";
   };
 
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib openssl ];
 
