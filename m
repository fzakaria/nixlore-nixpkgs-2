From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] root: add openblas and lapack into buildInputs
Date: Fri, 07 Jan 2022 01:21:51 +0000
Message-ID: <153787.patch.985c6117e5e4@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787/commits/985c6117e5e4b7ac5b54713573028973c0856166
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index ae06bf5aef3a..43af1093415d 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -8,6 +8,7 @@
 , ftgl
 , gl2ps
 , glew
+, lapack
 , libX11
 , libXpm
 , libXft
@@ -18,6 +19,7 @@
 , llvm_9
 , lz4
 , xz
+, openblas
 , pcre
 , nlohmann_json
 , pkg-config
@@ -54,10 +56,12 @@ stdenv.mkDerivation rec {
     pcre
     zlib
     zstd
+    lapack
     libxml2
     llvm_9
     lz4
     xz
+    openblas
     xxHash
     libAfterImage
     giflib
