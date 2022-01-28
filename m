From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macdylibbundler: 1.0.0 -> 1.0.4
Date: Fri, 28 Jan 2022 11:43:27 +0000
Message-ID: <157130.patch.63a65f2d1aca@nixpkgs.nixlore.dev>
In-Reply-To: <157130@nixpkgs.nixlore.dev>
References: <157130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157130/commits/63a65f2d1acaff52ec38e027e67cf2f98a615273
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/macdylibbundler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
index dbcd49dcfbe4..504b79c50048 100644
--- a/pkgs/development/tools/misc/macdylibbundler/default.nix
+++ b/pkgs/development/tools/misc/macdylibbundler/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "macdylibbundler";
-  version = "1.0.0";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "auriamg";
     repo = "macdylibbundler";
     rev = version;
-    sha256 = "02w04qvaf9v8yw8bgncx5qj3jx08xdfa855isvq92q27hsb8m8hv";
+    sha256 = "0j4ij48jf5izgymzxxaakf6vc50w9q0761yir6nfj1n6qlnrlidf";
   };
 
   nativeBuildInputs = [ makeWrapper ];
